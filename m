From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Fri, 19 Oct 2018 20:04:43 +0000
Message-ID: <48721.rc226766686@nixpkgs.nixlore.dev>
In-Reply-To: <48721.patch.eae890db1201@nixpkgs.nixlore.dev>
References: <48721@nixpkgs.nixlore.dev> <48721.patch.eae890db1201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721#discussion_r226766686
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
> @@ -240,7 +240,6 @@ stdenv.mkDerivation ({
>      # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
>      # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
>      ++ (optional hostPlatform.isDarwin gnused)
> -    ++ (optional hostPlatform.isDarwin targetPackages.stdenv.cc.bintools)

I think you missed one on line 238 here.
