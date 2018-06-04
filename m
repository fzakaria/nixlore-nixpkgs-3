From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Mon, 04 Jun 2018 18:45:12 +0000
Message-ID: <40990.rc192842500@nixpkgs.nixlore.dev>
In-Reply-To: <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r192842500
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -72,6 +72,23 @@ rec {
> [...]
> +      # Pointless to do this on a remote machine.
> +      preferLocalBuild = true;
> +      allowSubstitutes = false;
> +    }
> +    ''
> +    n=$out/bin/${name}
> +    mkdir -p "$(dirname "$n")"
> +    echo -n '${code}' > code.c

it's probably better to use `passAsFile` for this.
