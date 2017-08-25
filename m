From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: fix references to qt plugins
Date: Fri, 25 Aug 2017 15:31:49 +0000
Message-ID: <28515.rc135287852@nixpkgs.nixlore.dev>
In-Reply-To: <28515.rc135012068@nixpkgs.nixlore.dev>
References: <28515@nixpkgs.nixlore.dev> <28515.rc135012068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28515#discussion_r135287852
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phantomjs2/default.nix b/pkgs/development/tools/phantomjs2/default.nix
> @@ -104,6 +104,10 @@ in stdenv.mkDerivation rec {
>      rm -r ../__nix_qt5__
>    '';
>  
> +  postFixup = ''

@ttuegel Fair enough, any idea what would be a good place to document this? I’m surely not the only one who relies heavily on `nix-shell` for development tools and while Qt applications might not often fall into this category, `phantomjs` shows that some tools certainly do so other people are bound to be confused by this.
