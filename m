From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddgr: 1.1 -> 1.6
Date: Wed, 20 Feb 2019 20:33:32 +0000
Message-ID: <56100.rc258664293@nixpkgs.nixlore.dev>
In-Reply-To: <56100.patch.0094157f86b6@nixpkgs.nixlore.dev>
References: <56100@nixpkgs.nixlore.dev> <56100.patch.0094157f86b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56100#discussion_r258664293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddgr/default.nix b/pkgs/applications/misc/ddgr/default.nix
> @@ -1,29 +1,17 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -     sha256 = "1rxr3biq0mk4m0m7dsxr70dhz4fg5siil5x5fy9nymcmhvcm1cdc";
> -     name = "Fix-zsh-completion.patch";
> -     url = "https://github.com/jarun/ddgr/commit/10c1a911a3d5cbf3e96357c932b0211d3165c4b8.patch";
> -    })
> -  ];
> +  buildInputs = [ python3Packages.python ];

```suggestion
  buildInputs = [ python3 ];
```
