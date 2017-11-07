From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Tue, 07 Nov 2017 13:36:00 +0000
Message-ID: <31137.rc149368068@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc149313881@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc149313881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r149368068
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix b/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp -r ${src}/* .
> +    HOME=. npm install --force --ignore-scripts --only=production
> +    for f in $(find node_modules -name package.json); do
> +      # https://github.com/npm/npm/issues/10393
> +      jq -S 'delpaths(keys | map(select(startswith("_")) | [.]))' $f > $f.tmp
> +      mv $f.tmp $f
> +    done
> +    mv node_modules $out

@Mic92 Thanks! I'll test it with another package or two and then I'll move it to `build-support`. Pretty sure it's deterministic now, but ignoring scripts might be a problem with some builds. Running scripts will likely cause different checksums for different platforms/architectures.

I also have a fetcher for Maven/Leiningen project dependencies: 
https://github.com/yegortimoshenko/overlay/blob/master/pkgs/fetchMaven/default.nix
