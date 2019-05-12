From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Sun, 12 May 2019 23:45:35 +0000
Message-ID: <61114.rc283160613@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r283160613
X-GitHub-Login: alyssais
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

`bundix -l` ;)
