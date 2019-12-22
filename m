From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.26.4 -> 0.26.5
Date: Sun, 22 Dec 2019 09:03:17 +0000
Message-ID: <75933.rc360691796@nixpkgs.nixlore.dev>
In-Reply-To: <75933.rc359880787@nixpkgs.nixlore.dev>
References: <75933@nixpkgs.nixlore.dev> <75933.rc359880787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75933#discussion_r360691796
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DUSE_BUNDLED_DEPS=OFF"
>      "-DSYSDIG_VERSION=${version}"
> +    "-DCREATE_TEST_TARGETS=OFF"

The tests were not executed before and this is also not feasible since we cannot load the sysdig kernel module.
