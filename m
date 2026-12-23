From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:35:36 +0000
Message-ID: <595228.rc5031883851@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.f2c69d70c5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031883851
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223113536.2sCcvhr0D0qxGwih0lbMv2x1y9eUeV1Cz5DWBZ19_xw@z>

> diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
> @@ -0,0 +1,244 @@
> [...]
> +        assertion = cfg.boardPackage != null;
> +        message = "services.fastrpc.boardPackage must be set when FastRPC is enabled.";
> +      }
> +      {
> +        assertion = configurationFile != null;
> +        message = ''
> +          FastRPC requires services.fastrpc.machineName or an explicit
> +          hardware.deviceTree.name with hardware.deviceTree.enable.

FastRPC greps machine name only from deviceTree and doesn't accept any customizations, thus we should omit `cfg.machineName` at all and hide behind simpler

```
MODEL="$(fdtget ${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name} / model)"
```

and inject this MODEL into yaml (pls search maybe nix has a helper for generating yaml beautifully)
