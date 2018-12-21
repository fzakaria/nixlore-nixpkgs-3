From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudfoundry-cli: fix build on multiple platforms, notably darwin. also bump -> 6.41.0
Date: Fri, 21 Dec 2018 08:24:08 +0000
Message-ID: <52519.rc243515665@nixpkgs.nixlore.dev>
In-Reply-To: <52519.patch.9046038d6cde@nixpkgs.nixlore.dev>
References: <52519@nixpkgs.nixlore.dev> <52519.patch.9046038d6cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52519#discussion_r243515665
X-GitHub-Login: Mic92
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

I think that should be throw instead of abort.
