From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added macOS compatibility to portmidi-3.17
Date: Thu, 20 Apr 2017 17:59:58 +0000
Message-ID: <24855.rc112520535@nixpkgs.nixlore.dev>
In-Reply-To: <24855.rc112011777@nixpkgs.nixlore.dev>
References: <24855@nixpkgs.nixlore.dev> <24855.rc112011777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24855#discussion_r112520535
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
> @@ -44,14 +46,38 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreAudio.framework" \
> +      "${CoreAudio}/Library/Frameworks/CoreAudio.framework"
> +    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreFoundation.framework" \
> +      "${CF}/Library/Frameworks/CoreFoundation.framework"
> +    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreMIDI.framework" \
> +      "${CoreMIDI}/Library/Frameworks/CoreMIDI.framework"
> +    substituteInPlace ./${path}/CMakeLists.txt --replace "CoreServices.framework" \
> +      "${CoreServices}/Library/Frameworks/CoreServices.framework"

To clarify, I think something like this should make most of the patch file redundant.

```
substituteInPlace pm_dylib/CMakeLists.txt \
    --replace '${FRAMEWORK_PATH}/CoreAudio.framework' "${CoreAudio}/Library/Frameworks/CoreAudio.framework"
...
```
