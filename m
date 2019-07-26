From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: fix cargo flag for release/debug build
Date: Fri, 26 Jul 2019 06:00:27 +0000
Message-ID: <61521.rc307598444@nixpkgs.nixlore.dev>
In-Reply-To: <61521.patch.8a734e34f3ba@nixpkgs.nixlore.dev>
References: <61521@nixpkgs.nixlore.dev> <61521.patch.8a734e34f3ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61521#discussion_r307598444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -103,7 +105,7 @@ in stdenv.mkDerivation (args // {
>        "CC_${stdenv.hostPlatform.config}"="${ccForHost}" \
>        "CXX_${stdenv.hostPlatform.config}"="${cxxForHost}" \
>        cargo build \
> -        --${buildType} \
> +        ${releaseFlag} \

```suggestion
        ${optionalString (buildType == "release") "--release"} \
```
