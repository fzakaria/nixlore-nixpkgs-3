From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: assorted cleanups
Date: Wed, 08 Mar 2017 16:06:27 +0000
Message-ID: <23642.rc104952143@nixpkgs.nixlore.dev>
In-Reply-To: <23642.rc104950997@nixpkgs.nixlore.dev>
References: <23642@nixpkgs.nixlore.dev> <23642.rc104950997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23642#discussion_r104952143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -1,76 +1,80 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://pypi/b/${pname}/${name}.tar.gz";
> -    sha256 = "0wklrn4fszac9wi8zw3vbsznwyff6y57cz0i81zvh46skb6n3086";
> -  };
> +let
> +  withPlugins = plugins: runCommand "wrapped-${package.name}" { buildInputs = [ makeWrapper ]; } ''
> +    makeWrapper ${package}/bin/buildbot $out/bin/buildbot \
> +      --set PYTHONPATH ${lib.makeSearchPathOutput "lib" pythonPackages.python.sitePackages plugins}

Yep. Earlier there was a PR to change `--prefix PYTHONPATH` to `--set PYTHONPATH`. I didn't want that because `PYTHONPATH` is still a Python feature. That's the reason we now patch scripts. Now you break that feature ;-)
