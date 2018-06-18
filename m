From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 15:57:59 +0000
Message-ID: <42134.rc196132524@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196125043@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196125043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196132524
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/journaldriver/default.nix b/pkgs/tools/misc/journaldriver/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner  = "aprilabank";
> +    repo   = "journaldriver";
> +    rev    = "v${version}";
> +    sha256 = "19vb6hk65cvf4401hjg52q8ihkhcykrx72llv7m08bwpz59rycs2";
> +  };
> +
> +  # Disable tests in nixpkgs
> +  doCheck = false;

Mostly decided to do that due to the time it takes to build the entire dependency chain, which will happen twice for running tests & non-tests.

The release versions have already had tests run (otherwise they wouldn't have gone into upstream master) and since all dependencies are pinned it should be fine.

Normally I'd package a Rust tool by using the `buildRustCrate` (which doesn't run tests at all), but that's not resolving the dependency on libsystemd correctly for some reason and has no obvious (read: documented) way to override the dependencies it figures out.

If you think tests should be enabled I don't mind enabling them :)
