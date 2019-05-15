From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 15 May 2019 18:57:24 +0000
Message-ID: <61114.rc284403810@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc283160613@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc283160613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284403810
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-ruby-packages b/maintainers/scripts/update-ruby-packages
> @@ -0,0 +1,14 @@
> [...]
> +
> +set -euf -o pipefail
> +
> +(
> +  cd pkgs/development/ruby-modules/with-packages
> +  rm -f gemset.nix Gemfile.lock
> +  bundle lock
> +  bundix

`bundix -l` is not as reliable as I want it to be, and doesn't add that much of a speedup given that all gems are cached on disk anyway.
