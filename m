From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.4.1 -> 2.5.2
Date: Wed, 12 Aug 2020 18:33:12 +0000
Message-ID: <88200.rc469460476@nixpkgs.nixlore.dev>
In-Reply-To: <88200.rc469458030@nixpkgs.nixlore.dev>
References: <88200@nixpkgs.nixlore.dev> <88200.rc469458030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88200#discussion_r469460476
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
> @@ -9,49 +9,40 @@
> [...]
>    nativeBuildInputs = [ cmake libtool ];
>    propagatedBuildInputs = [ ilmbase zlib ];
> 
> -  postPatch =
> -    if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "glibc")
> -      then
> -        ''
> -          patch -p0 < ${non_glibc_fpstate_patch}

This fixes it:

```diff
-      sha256 = "0appzbs9pd6dia5pzxmrs9ww35shlxi329ks6lchwzw4f2a81arz";
+      sha256 = "1bmyg4qfbz2p5iflrakbj8jzs85s1cf4cpfyclycnnqqi45j8m8d";
+      # The patch's files are written as `IlmBase/...`, this turns it into
+      # `a/IlmBase/...`, so that the `patch -p1` that `patches` does works.
+      extraPrefix = ""; # Changing this requires changing the `sha256` (fixed-output)!
```

It works because of https://github.com/NixOS/nixpkgs/blob/07f111eac53bd351dc8e509751e1a2f5d38111ae/pkgs/build-support/fetchpatch/default.nix#L31-L34

which I find confusing; you'd think `extraPrefix = ""` doesn't do anything, but it puts an `a/` prefix in.

But I'll force-push that fix into this PR.
