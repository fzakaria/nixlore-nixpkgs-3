From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: Fix build with Poppler 0.84
Date: Sun, 09 Feb 2020 03:52:58 +0000
Message-ID: <79585.rc376752700@nixpkgs.nixlore.dev>
In-Reply-To: <79585.patch.bef28375792f@nixpkgs.nixlore.dev>
References: <79585@nixpkgs.nixlore.dev> <79585.patch.bef28375792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79585#discussion_r376752700
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -25,6 +25,11 @@ mkDerivation rec {
>        url = "https://github.com/scribusproject/scribus/commit/b51c2bab4d57d685f96d427d6816bdd4ecfb4674.patch";
>        sha256 = "031yy9ylzksczfnpcc4glfccz025sn47zg6fqqzjnqqrc16bgdlx";
>      })
> +    # fix build with Poppler 0.84

Would be good to put a

```
# TODO: Remove with scribus version >= A.B.C
```

in case you know that it'll be released with the next version (e.g. when it's already in its `master`.
