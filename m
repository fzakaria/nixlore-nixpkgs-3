From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Fri, 20 Dec 2019 21:08:44 +0000
Message-ID: <75832.c568088470@nixpkgs.nixlore.dev>
In-Reply-To: <75832@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#issuecomment-568088470
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious, when I try to build `nodePackages_13_x.dat` I get

```
…
> utp-native@1.7.3 install /nix/store/i3bma2xgsz43ncfciz2500brnbld85pq-node_dat-13.13.1/lib/node_modules/dat/node_modules/discovery-swarm/node_modules/utp-native
> node-gyp-build

sh: node-gyp-build: command not found
…
```

If I try to build `nodePackages_13_x.sodium-native` directly I get an error about attribute `node-gyp-build` not even existing, probably because you didn't declare it in the packages. FWIW the generated `sodium-native` package already seems to declare `node-gyp-build` in its `dependencies` list, I don't know what actually happens with that list, though surely we don't need to declare it directly in the packages list (the dependency that `dat` declares also includes `node-gyp-build` in there).

As for the error I printed, looking at this file there's two different `utp-native` dependencies, one is a direct dependency of `dat` as `utp-native-2.1.5` and this declares its own dependency on `node-gyp-build` but `utp-native-1.7.3` is a transitive dependency and does not declare this.

In any case, given how this works, declaring the `buildInputs` on `sodium-native` directly doesn't affect the dependency declared by `dat` because it doesn't tie back to the `nodePackages` set. It's entirely possible that we do have to just declare this as a `buildInput` to `dat` directly after all.
