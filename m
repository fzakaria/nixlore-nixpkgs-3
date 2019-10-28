From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbacktrace: init at 2018-06-05
Date: Mon, 28 Oct 2019 14:37:23 +0000
Message-ID: <72161.rc339598878@nixpkgs.nixlore.dev>
In-Reply-To: <72161.rc339531808@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev> <72161.rc339531808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161#discussion_r339598878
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

If a license is set to unfree then users need to explicitly opt in to allow nonfree software, I wouldn't say it's just informational. Thanks :+1:
