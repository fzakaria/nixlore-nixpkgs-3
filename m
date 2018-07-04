From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.128100.0627 -> 2.2.128200.0702
Date: Wed, 04 Jul 2018 19:27:29 +0000
Message-ID: <42922.rc200191917@nixpkgs.nixlore.dev>
In-Reply-To: <42922.rc199879585@nixpkgs.nixlore.dev>
References: <42922@nixpkgs.nixlore.dev> <42922.rc199879585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42922#discussion_r200191917
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -52,8 +54,19 @@ in stdenv.mkDerivation {
> [...]
> +      cat >$out/bin/zoom-us <<EOF
> +      #!${stdenv.shell} -e
> +      export QSG_INFO=1
> +      export PATH="${stdenv.lib.makeBinPath [ pciutils procps ]}"${"\\\${PATH:+':'}"}"\$PATH"
> +      export LD_LIBRARY_PATH="${stdenv.lib.makeLibraryPath [ libpulseaudio ]}"${"\\\${LD_LIBRARY_PATH:+':'}"}"\$LD_LIBRARY_PATH"
> +      cd $packagePath
> +      exec ./zoom "\$@"
> +      EOF

You seem to want to do (from makeWrapper.sh's source):
```
# --run   COMMAND   : run command before the executable
#                     The command can push extra flags to a magic list variable
#                     extraFlagsArray, which are then added to the invocation
#                     of the executable
```
