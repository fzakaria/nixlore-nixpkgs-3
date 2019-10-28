From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbacktrace: init at 2018-06-05
Date: Mon, 28 Oct 2019 14:00:10 +0000
Message-ID: <72161.rc339577798@nixpkgs.nixlore.dev>
In-Reply-To: <72161.patch.4d3baf68ba6c@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev> <72161.patch.4d3baf68ba6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161#discussion_r339577798
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    "--enable-static=${yesno enableStatic}"
> +    "--enable-shared=${yesno enableShared}"
> +  ];
> +  passthru.static = callPackage ./. { enableStatic = true; enableShared = false; };
> +  meta = with stdenv.lib; {
> +    description = "A C library that may be linked into a C/C++ program to produce symbolic backtraces";
> +    homepage = https://github.com/ianlancetaylor/libbacktrace;
> +    author = "Ian Lance Taylor <iant@golang.org>";

```suggestion
```

author is an unrecognized meta attribute
