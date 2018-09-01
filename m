From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] buildbot: Python 3 support and other improvements
Date: Sat, 01 Sep 2018 11:03:45 +0000
Message-ID: <45890.rc214510793@nixpkgs.nixlore.dev>
In-Reply-To: <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
References: <45890@nixpkgs.nixlore.dev> <45890.patch.73c523a605d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45890#discussion_r214510793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -1,27 +1,42 @@
> [...]
> +      makeWrapper ${package}/bin/buildbot $out/bin/buildbot \
> +        --prefix PYTHONPATH : "${package}/${python.sitePackages}:$PYTHONPATH"
> +      ln -sfv ${package}/lib $out/lib
> +    '';
> +
> +    passthru = package.passthru // {
> +      inherit (package) python;
> +      withPlugins = moarPlugins: withPlugins (moarPlugins ++ plugins);

`morePlugins`
