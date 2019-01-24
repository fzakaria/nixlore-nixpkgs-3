From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-compute-image: don't use <nixpkgs>
Date: Thu, 24 Jan 2019 14:31:16 +0000
Message-ID: <54539.rc250627113@nixpkgs.nixlore.dev>
In-Reply-To: <54539.patch.622f97ac2b94@nixpkgs.nixlore.dev>
References: <54539@nixpkgs.nixlore.dev> <54539.patch.622f97ac2b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54539#discussion_r250627113
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -18,7 +18,7 @@ in
>        rm $out/disk.raw
>        popd
>      '';
> -    configFile = <nixpkgs/nixos/modules/virtualisation/google-compute-config.nix>;
> +    configFile = ./google-compute-config.nix;

This one is fine and sufficient - we want the file from this directory, not from a random `<nixpkgs>` channel.
