From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sat, 02 Jun 2018 16:56:33 +0000
Message-ID: <41382.rc192564478@nixpkgs.nixlore.dev>
In-Reply-To: <41382.rc192545356@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev> <41382.rc192545356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#discussion_r192564478
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
> @@ -1,19 +1,18 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  # don't use $T(E)MP which is set to the build directory
> -  configureFlags= [ "--enable-tmpdir=/tmp" ];
> +  # lregex.c:411:4: error: format not a string literal and no format arguments [-Werror=format-security]
> +  hardeningDisable = [ "format" ];

I don't think we should make this change. The latest available release (816, which we have now) is from 2014, this PR downgrades to a 2009 version (IIRC, with some CVE vulnerabilities). The 816 code is still there at https://sourceforge.net/p/ctags/code/HEAD/tree/trunk/ .
