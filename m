From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:24:10 +0000
Message-ID: <555814.rc3891494863@nixpkgs.nixlore.dev>
In-Reply-To: <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev> <555814.patch.ebfd79222803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#discussion_r3891494863
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260831032410.H4JG9o9xyOxCrLAOignCU1LPJUih_yyR4B-zu3IttWU@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -1,103 +1,10 @@
> [...]
> -      license
> -      maintainers
> -      mainProgram
> -      platforms
> -      ;
> -  };
> -}
> +lib.warn "t3code: now defaults to the server/CLI build (t3code-cli). The Electron desktop app moved to t3code-desktop." t3code-cli

we must remove `pkgs/by-name/t3/t3code/package.nix` and add an alias to `pkgs/top-level/aliases.nix` and it should keep pointing to the desktop app

```nix
t3code = t3code-desktop; # Added 2026-08-20
```
or
```nix
t3code = warnAlias "'t3code' has been renamed to 't3code-desktop'" t3code-desktop; # Added 2026-08-30
```
this will be kept until next release is out, and then it will be converted to throw
