From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: init at 0.5.1
Date: Wed, 04 Jan 2017 03:04:51 +0000
Message-ID: <21605.rc94524193@nixpkgs.nixlore.dev>
In-Reply-To: <21605.rc94504149@nixpkgs.nixlore.dev>
References: <21605@nixpkgs.nixlore.dev> <21605.rc94504149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21605#discussion_r94524193
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/stellar-core.nix b/pkgs/applications/altcoins/stellar-core.nix
> @@ -0,0 +1,48 @@
> [...]
> +    leaveDotGit = true;
> +  };
> +
> +  buildInputs = [ autoconf automake libtool pkgconfig git ];
> +
> +  propagatedBuildInputs = [ bison flex postgresql ];
> +
> +  patches = [ ./stellar-core-dirty-version.patch ];

It bothers me that `substituteInPlace` doesn't fail if it doesn't match anything. If the makefile changes in a future version, the substitution could just stop working and likely no one would notice. The patch approach will fail fast, which seems preferable?
