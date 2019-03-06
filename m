From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Wed, 06 Mar 2019 22:24:54 +0000
Message-ID: <56973.rc263163187@nixpkgs.nixlore.dev>
In-Reply-To: <56973.rc263109200@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.rc263109200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r263163187
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -143,6 +145,11 @@ let
>        # ++ optional (versionRange "68" "72") ( githubPatch "<patch>" "0000000000000000000000000000000000000000000000000000000000000000" )
>      ] ++ optionals (!stdenv.cc.isClang && (versionRange "71" "72")) [
>        ( githubPatch "65be571f6ac2f7942b4df9e50b24da517f829eec" "1sqv0aba0mpdi4x4f21zdkxz2cf8ji55ffgbfcr88c5gcg0qn2jh" )
> +    ] ++ optionals (VAAPISupport && (versionRange "72" "73")) [
> +      ./patches/enable-vaapi-72.patch
> +      ./patches/vaapi-relax-the-version-check-for-VA-API-72.patch
> +      ./patches/enable-mojo-video-decoders-by-default-72.patch

I had thought so, and may have said so, but I think @hyperfekt pointed out that the patch to enable-by-default and add the disable-hw-accel flag is still needed. After looking more, I agree with that conclusion and have been having success including it for all builds (dev/beta/stable) on my branch.

AFAIK, and from trying to look for these commits upstream, for 73+, only the "enable-mojo-video-..." patch will be needed.
