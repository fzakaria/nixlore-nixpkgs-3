From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 20:14:28 +0000
Message-ID: <18792.rc79922354@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79907691@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79907691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79922354
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -184,6 +184,7 @@ stdenv.mkDerivation (attrs // {
>        --install-dir "$GEM_HOME" \
>        --build-root '/' \
>        --backtrace \
> +      --no-env-shebang \

Good question. Most packages should either user the bundlerEnv or gemPackage which don't have these issues. But it's possible that some badly designed project could call `gem install`. I that case running `patchShebangs` in the postInstall would fix the issue but it's possible that this change could introduce a regression for those packages.
