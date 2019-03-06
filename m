From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Wed, 06 Mar 2019 22:21:10 +0000
Message-ID: <56973.rc263161871@nixpkgs.nixlore.dev>
In-Reply-To: <56973.rc263109007@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.rc263109007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r263161871
X-GitHub-Login: amazari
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

Are they in the tree ? What release will they be included in ? I haven't really checked chromium history log tbh.
My thinking was to only apply those to 72.xx as 73 should barely need any patching. I think versionRange is non-inclusive in its upper range.
