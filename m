From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Mon, 10 Oct 2016 12:57:25 +0000
Message-ID: <19361.rc82597979@nixpkgs.nixlore.dev>
In-Reply-To: <19361.rc82524290@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev> <19361.rc82524290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#discussion_r82597979
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/deps.nix b/pkgs/applications/version-management/gogs/deps.nix
> @@ -0,0 +1,452 @@
> [...]
> +      type = "git";
> +      url = "https://github.com/lib/pq";
> +      rev = "50761b0867bd1d9d069276790bcd4a3bccf2324a";
> +      sha256 = "1bz46slzri958wdnvlvyx12bp3pmy8iny5m0m16i3n8h1q84dhp5";
> +    };
> +  }
> +  {
> +    goPackagePath = "github.com/mattn/go-sqlite3";

It works fine without.
Other packages ([1](https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/pkgs/shells/elvish/default.nix), [2](https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/pkgs/development/tools/textql/default.nix)) that depend on `go-sqlite3` also don't include it.
