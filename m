From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Wed, 28 Feb 2018 16:47:52 +0000
Message-ID: <36109.rc171310009@nixpkgs.nixlore.dev>
In-Reply-To: <36109.rc171216696@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev> <36109.rc171216696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#discussion_r171310009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cargoSha256 = "0zpdsq96xffdcgi4b9s5gj0v0j4riqp0frqwqv8d4sczhlp2yq31";
> +
> +  meta = with stdenv.lib; {
> +    description = "GTK ui for neovim written in rust using gtk-rs bindings. With ligatures support.";
> +    homepage = https://github.com/daa84/neovim-gtk;
> +    license = with licenses; [ gpl3 ];
> +    platforms = platforms.all;

Nixos makes it kinda hard to try programs since you need to know nix to create the packages instead of just relying on the typical rust or python ecosystem. It's also difficult to ask for perfect packages from the start (like the wrapping thing, running the tests). I believe we need an overlay with a lower entry bar than nixpkgs, close to wiki-based (since the maintainer resource is scarce).
