From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cri-o, buildah: add wrappers
Date: Sun, 17 May 2020 02:29:47 +0000
Message-ID: <86637.rc426209799@nixpkgs.nixlore.dev>
In-Reply-To: <86637.patch.efa149a74471@nixpkgs.nixlore.dev>
References: <86637@nixpkgs.nixlore.dev> <86637.patch.efa149a74471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86637#discussion_r426209799
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -23,55 +25,90 @@ in
> [...]
> +      ${optionalString (cfg.pauseCommand != null) ''pause_command = "${cfg.pauseCommand}"''}
>  
>        [crio.network]
>        plugin_dirs = ["${pkgs.cni-plugins}/bin/"]
> -      network_dir = "/etc/cni/net.d/"
>  
>        [crio.runtime]
> -      conmon = "${pkgs.conmon}/bin/conmon"

@saschagrunert Apologies for asking you to keep this in #86290 and then removing it here anyway, the wrapper end up being the best approach.
