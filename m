From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbacktrace: init at 2018-06-05
Date: Mon, 28 Oct 2019 13:57:01 +0000
Message-ID: <72161.rc339575966@nixpkgs.nixlore.dev>
In-Reply-To: <72161.rc339531808@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev> <72161.rc339531808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161#discussion_r339575966
X-GitHub-Login: vyp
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

It seems like a minor difference that results in almost the same effect, I would say it's ok but I'm not a lawyer. The difference is that this license doesn't mention contributors' names as names that cannot be used to endorse derived software without permission. But "author" vs "copyright holder" are probably the same meaning. :woman_shrugging: 

> And libbacktrace never explicitly says that it uses BSD-3, though the GCC source, which vendors it, says: [...]

Well I saw that the readme for https://github.com/ianlancetaylor/libbacktrace says that as well, or is that already what you meant? Is that repository not the canonical source? Because the c source files also seem to have the same bsd3-like license header.
