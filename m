From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: init at 0.4.2
Date: Wed, 25 Oct 2017 09:05:38 +0000
Message-ID: <30687.rc146794572@nixpkgs.nixlore.dev>
In-Reply-To: <30687.rc146784252@nixpkgs.nixlore.dev>
References: <30687@nixpkgs.nixlore.dev> <30687.rc146784252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30687#discussion_r146794572
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/bin/
> +    mkdir -p $out/lib/
> +    mkdir -p $out/share
> +    cp -r bin/* $out/bin
> +    cp -r share/* $out/share/
> +    cp -r lib/* $out/lib/
> +
> +    wrapProgram "$out/bin/kitty" --set PATH "$out/bin:/run/wrappers/bin:/run/current-system/sw/bin:${stdenv.lib.makeBinPath [ imagemagick ]}"

Because I did not know about --prefix :-) This is my first recipe besides just minor version updates.
