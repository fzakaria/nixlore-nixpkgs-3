From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 15:37:39 +0000
Message-ID: <42134.rc196125247@nixpkgs.nixlore.dev>
In-Reply-To: <42134.patch.1b08966db94d@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev> <42134.patch.1b08966db94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#discussion_r196125247
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/journaldriver/default.nix b/pkgs/tools/misc/journaldriver/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "19vb6hk65cvf4401hjg52q8ihkhcykrx72llv7m08bwpz59rycs2";
> +  };
> +
> +  # Disable tests in nixpkgs
> +  doCheck = false;
> +
> +  buildInputs = [ pkgconfig openssl systemd.dev ];

`buildInputs` should choose the dev outputs automatically, so I think it should also work with `s/systemd.dev/systemd`
