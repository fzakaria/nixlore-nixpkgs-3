From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 21:59:23 +0000
Message-ID: <69576.rc328844563@nixpkgs.nixlore.dev>
In-Reply-To: <69576.rc328839187@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.rc328839187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328844563
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -133,6 +133,9 @@ stdenv.mkDerivation {
>      find $out/share/man \( -name eVim.1 -or -name xxd.1 \) -delete
>    '';
>  
> +  # We rely on the user's Xcode install to build
> +  __noChroot = true;

In any case, most people on darwin aren't using sandboxing anyway, and punching holes won't allow ofBorg to build it because there's no way ofBorg will allow that (even if it has Xcode installed, which I wouldn't assume).
