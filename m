From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkDerivation: cleaner handling of the `name` argument
Date: Fri, 01 Feb 2019 17:21:20 +0000
Message-ID: <55053.rc253131492@nixpkgs.nixlore.dev>
In-Reply-To: <55053.patch.c6f8f8d98de0@nixpkgs.nixlore.dev>
References: <55053@nixpkgs.nixlore.dev> <55053.patch.c6f8f8d98de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55053#discussion_r253131492
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -177,14 +177,14 @@ rec {
>             "checkInputs" "installCheckInputs"
>             "__impureHostDeps" "__propagatedImpureHostDeps"
>             "sandboxProfile" "propagatedSandboxProfile"])
> -        // (lib.optionalAttrs (name == "")) {
> +        // (lib.optionalAttrs (!(attrs ? name))) {
>            name = "${attrs.pname}-${attrs.version}";
>          } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix)) {

This one also should probably make sure either name is set or pname & version are set.
