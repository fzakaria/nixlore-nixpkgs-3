From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vvenc: unbundle nlohmann_json
Date: Sun, 27 Dec 2026 07:39:36 +0000
Message-ID: <607837.rc5065120573@nixpkgs.nixlore.dev>
In-Reply-To: <607837.patch.18a6f9110f25@nixpkgs.nixlore.dev>
References: <607837@nixpkgs.nixlore.dev> <607837.patch.18a6f9110f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607837#discussion_r5065120573
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227073936.QBIE-2YipbJ_O7lRN_C7iFuIk4MTAC-B7-q3eGS58v4@z>

> diff --git a/pkgs/by-name/vv/vvenc/package.nix b/pkgs/by-name/vv/vvenc/package.nix
> @@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeBool "VVENC_INSTALL_FULLFEATURE_APP" true)
> -    (lib.cmakeBool "VVENC_ENABLE_THIRDPARTY_JSON" true)
> +    "-DVVENC_ENABLE_THIRDPARTY_JSON=SYSTEM"

Would prefer this to be in the same style as the other options here.

```suggestion
    (lib.cmakeFeature "VVENC_ENABLE_THIRDPARTY_JSON" "SYSTEM")
```
