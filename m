From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Thu, 24 Dec 2026 08:24:39 +0000
Message-ID: <595228.rc5043979584@nixpkgs.nixlore.dev>
In-Reply-To: <595228.rc5031883851@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.rc5031883851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5043979584
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224082439.KUrvfb1hAVXqoT5XfyrKuTiTWDp-VWZZ_thVj3Oz-n0@z>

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

UPD: let's keep overriding support, because I think we can probably try to implement automatic DTB selection, thus avoid setting `hardware.deviceTree` at all
