From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:14:11 +0000
Message-ID: <45890.rc214511053@nixpkgs.nixlore.dev>
In-Reply-To: <45890.rc214510715@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.rc214510715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214511053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -1,27 +1,42 @@
> [...]
> -    passthru.withPlugins = moarPlugins: withPlugins (moarPlugins ++ plugins);
> -  } ''
> -    makeWrapper ${package}/bin/buildbot $out/bin/buildbot \
> -      --prefix PYTHONPATH : "${package}/lib/python2.7/site-packages:$PYTHONPATH"
> -    ln -sfv ${package}/lib $out/lib
> -  '';
> +  # Can't use runCommand because it does not support propagatedBuildInputs
> +  withPlugins = plugins: toPythonModule (stdenv.mkDerivation {

This can simply be `python.withPackages`.
