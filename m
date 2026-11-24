From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Tue, 24 Nov 2026 03:07:03 +0000
Message-ID: <592304.rc4675021258@nixpkgs.nixlore.dev>
In-Reply-To: <592304.patch.f651db53c884@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev> <592304.patch.f651db53c884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#discussion_r4675021258
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124030703.n9zXtab1uOuEus0XqsozJCC9mCeEY_CmpAhgCHYjwyo@z>

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -158,6 +158,16 @@ cargoSetupBuildJobs() {
> [...]
> +# build dependencies and proc macros can probe libraries for the Nix host.
> +cargoSetupPkgConfig() {
> +  if [[ -n "${PKG_CONFIG_FOR_BUILD-}" && ! -v HOST_PKG_CONFIG ]]; then
> +    export HOST_PKG_CONFIG="$PKG_CONFIG_FOR_BUILD"
> +  fi
> +}
> +
> +postHooks+=(cargoSetupPkgConfig)

Please put this in a hook array that makes sense
