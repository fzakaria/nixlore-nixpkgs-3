From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:44:57 +0000
Message-ID: <595228.rc5031986897@nixpkgs.nixlore.dev>
In-Reply-To: <595228.rc5031883851@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.rc5031883851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031986897
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223114457.1I93ZiwwuyA9_P1o-_Obk2sQoNrz5xcUkrvSDwlbV2Q@z>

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

https://github.com/dmfrpro/glymur-hardware/blob/main/modules/fastrpc.nix#L50C11-L50C109
(example, not perfect)
