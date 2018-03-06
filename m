From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 06 Mar 2018 18:14:28 +0000
Message-ID: <33132.rc172610060@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc172053777@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc172053777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r172610060
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +  curl, glew, glfw, gnome2, jansson, libsamplerate, libzip,
> +  pkgconfig, rtaudio, rtmidi,
> +  ... }:
> +
> +with stdenv.lib;
> +
> +let
> +  plugins = {

About the plugin problem. I don't know if _vcvrack finding plugins over the global filesystem_ is the most Nix way of doing things. I think that for packages that can be extended with plugins it is acceptable to take these as an input argument, see for example [emacsWithPackages](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/emacs/wrapper.nix). This gives the users more flexibility to instantiate this package multiple times with different sets of plugins. This flexibility probably will not be needed in case of vcvrack, however, I think it is good practice.

Based this plea, I would like to refine my proposal from above to support a standard set of plugins:

vcvrack/default.nix:
```
{ stdenv, ... }:

plugins:
stdenv.mkDerivation rec {
  name = "Rack-${version}";
  ...
}
```

all-packages.nix:
```
vcvrackWithPlugins = callPackage ../applications/audio/vcvrack { };
vcvrack = userPlugins:
  let corePlugins =  import ../applications/audio/vcvrack/core-plugins.nix { inherit fetchFromGitHub; };
  in pkgs.vcvrackWithPlugins (corePlugins // userPlugins);
```

@mrVanDalo, what do you think?
