From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Mon, 28 Dec 2026 06:59:16 +0000
Message-ID: <595228.rc5071189709@nixpkgs.nixlore.dev>
In-Reply-To: <595228.rc5031883851@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.rc5031883851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5071189709
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228065916.T5HIhEGbcaweVHdbJAb6bENWuV0yWfo8pHPgNm66GC0@z>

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

i'll create PR with automatic DTB selection (ubuntu's stubble variant) today
