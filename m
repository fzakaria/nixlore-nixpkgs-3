From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: rubygems 2.7.7 -> 3.0.3
Date: Mon, 29 Apr 2019 11:38:53 +0000
Message-ID: <60394.rc279327808@nixpkgs.nixlore.dev>
In-Reply-To: <60394.patch.0ffedefb15d3@nixpkgs.nixlore.dev>
References: <60394@nixpkgs.nixlore.dev> <60394.patch.0ffedefb15d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60394#discussion_r279327808
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/rubygems/default.nix b/pkgs/development/interpreters/ruby/rubygems/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
> +    sha256 = "0b6b9ads8522804xv8b8498gqwsv4qawv13f81kyc7g966y7lfmy";
> +  };
> +
> +  patches = [
> +    ./0001-add-post-extract-hook.patch
> +    ./0002-binaries-with-env-shebang.patch
> +    ./0003-gem-install-default-to-user.patch

in general we try to use fetchPatch when possible to avoid growing the nixpkgs repo unnecessarily
