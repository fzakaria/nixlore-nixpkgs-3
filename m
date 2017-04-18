From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Tue, 18 Apr 2017 08:54:19 +0000
Message-ID: <24964.rc111901498@nixpkgs.nixlore.dev>
In-Reply-To: <24964.rc111821174@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.rc111821174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r111901498
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -33,117 +33,155 @@
> [...]
> -        [ "closure" config.system.build.toplevel ];
> -      inherit postVM;
> +    { preVM = prepareImage;
> +      buildInputs = with pkgs; [ utillinux e2fsprogs ];
> +      exportReferencesGraph = [ "closure" metaClosure ];
> +      postVM = ''
> +        ${if format == "raw" then ''
> +          mv $diskImage $out/nixos.img

So you figured everything yourself. Nice :-).

Some years ago, I tried to build a VBox image using Nix{,OS}. It took one hour to make a trivial image. Now I took me about 8min, download included. There are still three copies where one would be optimal, but it's already way faster.
