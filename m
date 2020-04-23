From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: add support for exporting sdk info
Date: Thu, 23 Apr 2020 16:03:34 +0000
Message-ID: <85844.rc413924752@nixpkgs.nixlore.dev>
In-Reply-To: <85844.rc413902742@nixpkgs.nixlore.dev>
References: <85844@nixpkgs.nixlore.dev> <85844.rc413902742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85844#discussion_r413924752
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
> @@ -110,11 +110,15 @@ runCommand "xcodebuild-${xcbuild.version}" {
> [...]
> +  # detecting this case and simulating the output; printing the header and appending the normal output via appending the sdk version to the positional
> +  # arguments we pass through to the wrapped xcodebuild.
>    makeWrapper ${xcbuild}/bin/xcodebuild $out/bin/xcodebuild \
>      --add-flags "-xcconfig ${xcconfig}" \
>      --add-flags "DERIVED_DATA_DIR=." \
>      --set DEVELOPER_DIR "$out" \
>      --set SDKROOT ${sdkName} \
> +    --run '[ "$#" -eq 2 ] && [ "$1" = "-version" ] && [ "$2" = "-sdk" ] && echo ${sdkName}.sdk - macOS ${sdkVer} \(macosx${sdkVer}\) && set -- "$@" "${sdkName}"' \

It appends the value of `sdkName` to the set of positional arguments, which are then later passed into the wrapped method.

Basically, it turns invocations like:
`xcodebuild -version -sdk`
into
`xcodebuild -version -sdk MacOSX10.12`

the latter of which is already supported, and (with the addition of the header being echoed), is very similar to what the "real" xcodebuild would print for the former.
