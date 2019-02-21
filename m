From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 21:10:41 +0000
Message-ID: <55998.rc259118071@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.0e88d17fb1ec@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.0e88d17fb1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r259118071
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -1,109 +1,76 @@
> [...]
> -    buildInputs = [ curl ];
> -
> -    buildPhase = ''
> -      export DMD=${dmd.out}/bin/dmd
> -      ./build.sh
> -    '';
> +stdenv.mkDerivation rec {
> +  name = "dubBuild-${version}";

```suggestion
  name = "dub-${version}";
```
