From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 20:56:11 +0000
Message-ID: <51110.rc236842520@nixpkgs.nixlore.dev>
In-Reply-To: <51110.patch.5c51ed9e1d27@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.patch.5c51ed9e1d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236842520
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -1,26 +1,33 @@
> [...]
> -   propagatedBuildInputs = [ jre ] ;
> -  buildInputs = [ makeWrapper gnused ] ;
> -   phases = "installPhase";
> -   installPhase = ''
> +
> +  propagatedBuildInputs = [ jre ] ;
> +
> +  phases = "installPhase";

This is not a good way. You are throwing away the standard `unpackPhase` and `fixupPhase`.
I think its fine to instead let the standard phases fail here, they should not terminate the build. You can ask to skip some of the phases by setting
```nix
stdenv.mkDerivation {
# ...
dontConfigure = true;
dontBuild = true;
# ...
}
```
Note that `dontConfigure` doesn't work at the moment, but it's worth to state the intent.
