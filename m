From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 31 Jul 2018 19:09:03 +0000
Message-ID: <43833.rc206649127@nixpkgs.nixlore.dev>
In-Reply-To: <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r206649127
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -35,14 +55,19 @@ patchShebangs() {
> [...]
>              if [ "$oldPath" = "" ]; then
>                  # If no interpreter is specified linux will use /bin/sh. Set
>                  # oldpath="/bin/sh" so that we get /nix/store/.../sh.
>                  oldPath="/bin/sh"
>              fi
> -            newPath="$(command -v "$(basename "$oldPath")" || true)"
> +
> +            oldCmd="$(basename "$oldPath")"

You don't even need to pull out basename anymore. The command subsitution isn't affected by the `PATH="${!pathName}"`. (It happens "before".)
