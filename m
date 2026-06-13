From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:39:34 +0000
Message-ID: <513364.rc3408644529@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408644529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613213934.87jNh9azMep6Koj9m-myxY0-w1JQL6cW2bOp8uvYg7c@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    "autoreconf.patch"
> +    "gcc-15.patch"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace configure --replace-fail 'ac_cv_sizeof_void_p=0' \
> +      'ac_cv_sizeof_void_p=${
> +        builtins.toString (

```suggestion
```
