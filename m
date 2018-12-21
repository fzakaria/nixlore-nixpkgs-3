From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudfoundry-cli: fix build on multiple platforms, notably darwin. also bump -> 6.41.0
Date: Fri, 21 Dec 2018 09:46:58 +0000
Message-ID: <52519.rc243533921@nixpkgs.nixlore.dev>
In-Reply-To: <52519.rc243515665@nixpkgs.nixlore.dev>
References: <52519@nixpkgs.nixlore.dev> <52519.rc243515665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52519#discussion_r243533921
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cloudfoundry-cli/default.nix b/pkgs/development/tools/cloudfoundry-cli/default.nix
> @@ -12,26 +12,35 @@ buildGoPackage rec {
> [...]
> +    if hps == "x86_64-darwin" then
> +      "out/cf-cli_osx"
> +    else if hps == "x86_64-linux" then
> +      "out/cf-cli_linux_x86-64"
> +    else if hps == "i686-linux" then
> +      "out/cf-cli_linux_i686"
> +    else
> +      abort "make target for this platform unknown";

ahok
