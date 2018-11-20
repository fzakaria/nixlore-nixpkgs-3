From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:54:37 +0000
Message-ID: <50747.rc235107753@nixpkgs.nixlore.dev>
In-Reply-To: <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235107753
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  name = "traverso-${version}";
> +  version = "0.49.5";
> +
> +  src = fetchgit {
> +    url = "https://git.savannah.gnu.org/git/traverso.git";
> +    rev = "2e215feaa9aebe104658c14d1820abdece7fb287";

This git repo is a mess... :/  That rev isn't actually v0.49.5.  CMakeLists even set:
```cmake
SET (VERSION_MAJOR "0")
SET (VERSION_MINOR "49")
SET (VERSION_PATCH "1")
```
... and there is no proper tag for the version.

So it would be better to `fetchurl` the source tarball at http://traverso-daw.org/traverso-0.49.5.tar.gz instead of fetching from the git repo
