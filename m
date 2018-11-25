From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusee-launcher: init at unstable-2018-07-14
Date: Sun, 25 Nov 2018 17:47:58 +0000
Message-ID: <50384.rc236083069@nixpkgs.nixlore.dev>
In-Reply-To: <50384.patch.042e81ae533b@nixpkgs.nixlore.dev>
References: <50384@nixpkgs.nixlore.dev> <50384.patch.042e81ae533b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50384#discussion_r236083069
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fusee-launcher/default.nix b/pkgs/development/tools/fusee-launcher/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, fetchFromGitHub
> +, pkgsCross
> +, makeWrapper
> +} :
> +
> +stdenv.mkDerivation rec {
> +  name = "fusee-launcher-${version}";
> +  version = "unstable-2018-11-14";

> If a package is not a release but a commit from a repository, then the version part of the name must be **the date of that (fetched) commit**.

<cite>— [13.2. Package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming)</cite>

Thus, the version should be *unstable-2018-07-14*.
