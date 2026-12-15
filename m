From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-discovery: skip failing test on darwin
Date: Tue, 15 Dec 2026 00:05:06 +0000
Message-ID: <602444.rc4922210497@nixpkgs.nixlore.dev>
In-Reply-To: <602444.patch.52bdb634e61f@nixpkgs.nixlore.dev>
References: <602444@nixpkgs.nixlore.dev> <602444.patch.52bdb634e61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602444#discussion_r4922210497
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
> @@ -49,6 +50,11 @@ buildPythonPackage (finalAttrs: {
>      vermin
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # PermissionError: [Errno 13] Permission denied
> +    "test_shim_unsearchable_directory_is_skipped"
> +  ];

It would have been nice to avoid all of those rebuilds on Linux.
```suggestion
  disabledTests = if stdenv.hostPlatform.isDarwin then [
    # PermissionError: [Errno 13] Permission denied
    "test_shim_unsearchable_directory_is_skipped"
  ] else null;
```
