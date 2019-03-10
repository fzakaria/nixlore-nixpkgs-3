From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: downgrade maxima to 5.41
Date: Sun, 10 Mar 2019 11:11:19 +0000
Message-ID: <57126.rc264033860@nixpkgs.nixlore.dev>
In-Reply-To: <57126.rc264029527@nixpkgs.nixlore.dev>
References: <57126@nixpkgs.nixlore.dev> <57126.rc264029527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57126#discussion_r264033860
X-GitHub-Login: timokau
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

After the update the patch didn't apply anymore, which broke `maxima-ecl`. Since all tests are now disabled anyway, I saw little point in putting in the effort of rebasing it.
