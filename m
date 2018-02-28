From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Wed, 28 Feb 2018 16:39:05 +0000
Message-ID: <36109.rc171306883@nixpkgs.nixlore.dev>
In-Reply-To: <36109.rc171216696@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev> <36109.rc171216696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#discussion_r171306883
X-GitHub-Login: jtojnar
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

I would say it is a problem. How often does someone pick up a package to maintain it? I would say a large fraction of packages is unmaintained, only occasionally being updated by a random passer-by discovering Repology. This leads to burn-outs of either the passers-by or the core maintainers reviewing the PRs.
