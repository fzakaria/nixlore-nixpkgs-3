From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 13:40:34 +0000
Message-ID: <20016.c257295873@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257295873
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The naming was changed to make the role of the resulting store objects more clear. When you build a docker image, part of what is being built is the docker layer; this is wrapped into the final image tarball. Prefixing the name with `docker-layer` simply makes it easier when looking at the contents of your nix store to see what the object is. The name of the layer _should_ only be used internally anyway, at least according to the "api" of `dockerTools.buildImage`.
2. `name` in this case is a nix concept; docker of course has its own naming scheme of `repository:tag`. There is no necessary relationship between the two; however if we call `baseNameOf` on `some.host.com/foo/bar:latest` then we will get a valid nix name (although, we might want or need to replace the `:` as well). In fact I went back and checked; in fact [before we were giving _every layer_ the name "docker-layer"](https://github.com/NixOS/nixpkgs/blob/1e8b69c35e23760645e49f5055abe787b6743468/pkgs/build-support/docker/default.nix#L159), so I think it's definitely an improvement to include the name in this. Of course we were also [using `baseNameOf`](https://github.com/NixOS/nixpkgs/blob/1e8b69c35e23760645e49f5055abe787b6743468/pkgs/build-support/docker/default.nix#L239) which as your issue brings up we have regressed from.
3. The names of the layers (as nix objects) are really incidental; as long as the nix expression knows how to find them, which it does because it references them via a [variable name](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L448), the build will succeed. The only problem here is that we are passing `name` directly to the `mkLayer` functions rather than `name = baseName` or `name = baseNameOf name`.
