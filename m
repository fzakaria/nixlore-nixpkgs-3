From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.12.1 -> 1.13.0
Date: Mon, 11 Feb 2019 15:31:43 +0000
Message-ID: <53873.rc255557441@nixpkgs.nixlore.dev>
In-Reply-To: <53873.patch.0ce675a3d539@nixpkgs.nixlore.dev>
References: <53873@nixpkgs.nixlore.dev> <53873.patch.0ce675a3d539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53873#discussion_r255557441
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -56,7 +56,7 @@ pythonPackages.buildPythonApplication rec {
>    propagatedBuildInputs = with pythonPackages; [
>      twisted foolscap nevow simplejson zfec pycryptopp darcsver
>      setuptoolsTrial setuptoolsDarcs pycrypto pyasn1 zope_interface
> -    service-identity pyyaml
> +    service-identity pyyaml magic-wormhole hypothesis treq

I don't think that Hypothesis needs to be propagated; could you instead put it in `checkInputs` or possibly `buildInputs`?
