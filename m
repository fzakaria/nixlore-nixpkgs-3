From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacegun: init at 0.3.3
Date: Thu, 27 Aug 2020 00:08:20 +0000
Message-ID: <70526.rc477733800@nixpkgs.nixlore.dev>
In-Reply-To: <70526.patch.10f8ff8b6ec7@nixpkgs.nixlore.dev>
References: <70526@nixpkgs.nixlore.dev> <70526.patch.10f8ff8b6ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70526#discussion_r477733800
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/spacegun/default.nix b/pkgs/applications/networking/cluster/spacegun/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +in
> +nodePackages."${packageName}".override {
> +  nativeBuildInputs = [ pkgs.makeWrapper ];
> +
> +  postInstall = ''
> +    # Patch shebangs in node_modules, otherwise the webpack build fails with interpreter problems
> +    patchShebangs --build "$out/lib/node_modules/spacegun/node_modules/"

This fixes errors like this:

```
sh: /nix/store/zay52n90397hcl16g4fp6dahiaiy9p0s-node_mini-media-player-v1.11.0/lib/node_modules/mini-media-player/node_modules/.bin/webpack: /usr/bin/env: bad interpreter: No such file or directory
```

I hope this improves the discoverability (searchengine) of this fix.
