From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Tue, 07 Nov 2017 09:41:15 +0000
Message-ID: <31137.rc149313881@nixpkgs.nixlore.dev>
In-Reply-To: <31137.patch.cc04a30b6e14@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.patch.cc04a30b6e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r149313881
X-GitHub-Login: Mic92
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

This snippet is actually pretty cool. We can use it to build other node.js applications without adding thousands of npm dependencies to nixpkgs.
