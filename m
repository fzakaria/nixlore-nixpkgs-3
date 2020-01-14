From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 21:32:59 +0000
Message-ID: <77632.rc366583372@nixpkgs.nixlore.dev>
In-Reply-To: <77632.rc366413670@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev> <77632.rc366413670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366583372
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -28,15 +31,19 @@ let
> [...]
> +    # Ensure consistent LC_VERSION_MIN_MACOSX and remove LC_UUID.
> +    export MACOSX_DEPLOYMENT_TARGET=${macosVersionMin}
> +    export NIX_LDFLAGS+=" -macosx_version_min ${macosVersionMin} -sdk_version ${appleSdkVersion} -no_uuid"
> +
>      # Workaround for https://openradar.appspot.com/22671534 on 10.11.
>      export gl_cv_func_getcwd_abort_bug=no
> +
> +    stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"

Docs say that `:-` means:

> If parameter is unset or null, the expansion of word is substituted. Otherwise, the value of parameter is substituted.

So yeah it sounds like the space is needed
