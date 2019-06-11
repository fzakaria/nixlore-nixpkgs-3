From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel: 0.24.0 -> 0.26.0
Date: Tue, 11 Jun 2019 20:27:23 +0000
Message-ID: <62336.rc292644917@nixpkgs.nixlore.dev>
In-Reply-To: <62336.patch.5d238e45de84@nixpkgs.nixlore.dev>
References: <62336@nixpkgs.nixlore.dev> <62336.patch.5d238e45de84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62336#discussion_r292644917
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -297,7 +365,9 @@ stdenv.mkDerivation rec {
>      cp ./bazel_src/scripts/zsh_completion/_bazel $out/share/zsh/site-functions/
>    '';
>  
> -  doInstallCheck = true;
> +  # Temporarily disabling for now. A new approach is needed for this derivation as Bazel
> +  # accesses the internet during the tests which fails in a sandbox.
> +  doInstallCheck = false;

Is this needed if we have `bazel.tests` anyway? Perhaps we can skip this step permanently?
