From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.4.1 -> 2.5.2
Date: Wed, 12 Aug 2020 18:28:57 +0000
Message-ID: <88200.rc469458030@nixpkgs.nixlore.dev>
In-Reply-To: <88200.patch.6a06f4fb627b@nixpkgs.nixlore.dev>
References: <88200@nixpkgs.nixlore.dev> <88200.patch.6a06f4fb627b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88200#discussion_r469458030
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

I don't think this can be removed, because the patch looks like

```
--- IlmBase/IexMath/IexMathFpu.cpp.orig
+++ IlmBase/IexMath/IexMathFpu.cpp
```

not starting with `a/IlmBase`, so `-p0` is required, and `patches` uses `-p1`.
