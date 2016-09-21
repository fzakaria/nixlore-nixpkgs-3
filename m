From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 19:00:00 +0000
Message-ID: <18792.rc79907691@nixpkgs.nixlore.dev>
In-Reply-To: <18792.patch.b8bcbec5fd50@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.patch.b8bcbec5fd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79907691
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -184,6 +184,7 @@ stdenv.mkDerivation (attrs // {
>        --install-dir "$GEM_HOME" \
>        --build-root '/' \
>        --backtrace \
> +      --no-env-shebang \

Are there packages, which call "gem install" from there build system?
Or is this not a problem, because those shebangs gets fixed later?
