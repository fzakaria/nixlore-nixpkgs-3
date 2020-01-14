From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 15:44:07 +0000
Message-ID: <77632.rc366413046@nixpkgs.nixlore.dev>
In-Reply-To: <77632.patch.68513e40711c@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev> <77632.patch.68513e40711c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366413046
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -28,15 +31,19 @@ let
> [...]
> -    stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
> -    export MACOSX_DEPLOYMENT_TARGET=10.12
>      export SDKROOT=
> -    export CMAKE_OSX_ARCHITECTURES=x86_64
> +
> +    # Ensure consistent LC_VERSION_MIN_MACOSX and remove LC_UUID.
> +    export MACOSX_DEPLOYMENT_TARGET=${macosVersionMin}
> +    export NIX_LDFLAGS+=" -macosx_version_min ${macosVersionMin} -sdk_version ${appleSdkVersion} -no_uuid"

I'm not sure how the linker works when you pass multiple values here. For instance, is `-macosx_version_min 10.12 -macosx_version_min 10.14` a valid argument list?
