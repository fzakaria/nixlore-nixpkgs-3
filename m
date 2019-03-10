From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: downgrade maxima to 5.41
Date: Sun, 10 Mar 2019 10:24:54 +0000
Message-ID: <57126.rc264032288@nixpkgs.nixlore.dev>
In-Reply-To: <57126.rc264029527@nixpkgs.nixlore.dev>
References: <57126@nixpkgs.nixlore.dev> <57126.rc264029527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57126#discussion_r264032288
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -70,10 +70,6 @@ stdenv.mkDerivation ({
>        url = "https://git.sagemath.org/sage.git/plain/build/pkgs/maxima/patches/maxima.system.patch?id=07d6c37d18811e2b377a9689790a7c5e24da16ba";
>        sha256 = "18zafig8vflhkr80jq2ivk46k92dkszqlyq8cfmj0b2vcfjwwbar";
>      })
> -    # There are some transient test failures. I hope this disables all those tests.
> -    # If those test failures ever happen in the non-ecl version, that should be
> -    # reportetd upstream.
> -    ./known-ecl-failures.patch

My impression: ECL Maxima is only worth the effort with Sage, so the ECL-specific code can be just present in the version used for Sage. As upstream changes in both Maxima and Sage (that might settle on some patches for Maxima before it is released upstream) happen, we can react to them accordingly.
