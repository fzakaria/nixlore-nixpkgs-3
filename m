From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: init at 0.5.1
Date: Tue, 03 Jan 2017 23:15:18 +0000
Message-ID: <21605.rc94504149@nixpkgs.nixlore.dev>
In-Reply-To: <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
References: <21605@nixpkgs.nixlore.dev> <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21605#discussion_r94504149
X-GitHub-Login: LnL7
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

Why the patch? Seems like you could just use substituteInPlace.
