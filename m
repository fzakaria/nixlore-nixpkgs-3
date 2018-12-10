From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Mon, 10 Dec 2018 19:38:30 +0000
Message-ID: <51842.rc240351523@nixpkgs.nixlore.dev>
In-Reply-To: <51842.patch.bdf6613d07a1@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev> <51842.patch.bdf6613d07a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#discussion_r240351523
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -149,7 +145,7 @@ let
>          postInstall = ''
>            # Update rubygems
>            pushd rubygems
> -          ${buildRuby} setup.rb
> +          ${buildRuby} setup.rb --destdir $GEM_HOME

Without `--destdir` it tries to install gemspec files in `buildRuby`.
