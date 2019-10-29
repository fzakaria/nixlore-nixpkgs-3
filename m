From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbacktrace: init at 2018-06-05
Date: Tue, 29 Oct 2019 10:40:58 +0000
Message-ID: <72161.rc340001662@nixpkgs.nixlore.dev>
In-Reply-To: <72161.rc339531808@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev> <72161.rc339531808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161#discussion_r340001662
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ];
> +  passthru.static = callPackage ./. { enableStatic = true; enableShared = false; };
> +  meta = with stdenv.lib; {
> +    description = "A C library that may be linked into a C/C++ program to produce symbolic backtraces";
> +    homepage = https://github.com/ianlancetaylor/libbacktrace;
> +    author = "Ian Lance Taylor <iant@golang.org>";
> +    maintainers = with maintainers; [ twey ];
> +    license = with licenses; [ nonfree ];

I mean that it's informational in the sense that if we say it's BSD-3 and it turns out not to be BSD-3, we aren't in legal trouble.  :)  So it's probably safe to mark it as BSD-3.
