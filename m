From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Wed, 16 Nov 2016 22:41:25 +0000
Message-ID: <19759.rc88348490@nixpkgs.nixlore.dev>
In-Reply-To: <19759.patch.13737257f239@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev> <19759.patch.13737257f239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r88348490
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -57,12 +57,13 @@ pythonPackages.buildPythonApplication (rec {
> [...]
> -
> -    # re-hardcode path to tail
> -    sed -i.bak 's|/usr/bin/tail|${coreutils}/bin/tail|' buildbot/scripts/logwatcher.py
>    '';
>  
>    postFixup = ''
> +    # re-hardcode path to tail
> +    sed -i 's|/usr/bin/tail|${coreutils}/bin/tail|' $out/lib/python2.7/site-packages/buildbot/scripts/logwatcher.py

If you did this in the `patchPhase` or `pre/postPatch`, you wouldn't have to remove the .pyc file, right?
