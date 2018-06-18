From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 16:19:50 +0000
Message-ID: <42134.rc196140005@nixpkgs.nixlore.dev>
In-Reply-To: <42134.rc196125043@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.rc196125043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196140005
X-GitHub-Login: infinisil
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

As long as the tests work, I think they should be on by default. Hydra will have it in the cache anyways, so it doesn't really matter how long it takes for the end user. Usually the only good reason to disable tests is because the tests require network access or something else that Nix doesn't have in the sandbox.
