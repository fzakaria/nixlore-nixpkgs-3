From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 18:34:20 +0000
Message-ID: <77632.rc366503797@nixpkgs.nixlore.dev>
In-Reply-To: <77632.rc366413046@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev> <77632.rc366413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366503797
X-GitHub-Login: LnL7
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

`MACOSX_DEPLOYMENT_TARGET` and `-macos_version_min` are closely related but not the same. AFAIK the variable is used by build systems and headers for version specific pragmas while the linker flag just configures the load command.

Alltho since it looks like the compiler always adds the flag based on the variable, overriding this original one, it's not really necessary. Added it just in case but should be fine to leave out if you're concerned about it.
