From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockertools buildImage: support new-style image specs
Date: Fri, 07 Dec 2018 08:44:18 +0000
Message-ID: <51528.c445162737@nixpkgs.nixlore.dev>
In-Reply-To: <51528@nixpkgs.nixlore.dev>
References: <51528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51528#issuecomment-445162737
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc hmm, yes, maybe we need our own tooling :(

We would also need a function that pushes an image on top of a parent image. In our current tooling, this part is quite complicated (to ignore already existing files). I wonder how this is required thanks to `buildLayeredImage`: all files are in the store and only links are created, so by construction, we avoid (at least reduce) the duplicated files problem.

Regarding the tooling, I wonder how a combination of `umoci` + `skopeo` could do the job:
- `createLayer :: Dir -> Layer`
  `umoci` creates a single layered image and `skopeo` extracts its layer (`skopeo copy dir://`).
- `makeImage :: [Layer] -> Image`
  we create a directory of layers and use `skopeo copy dir://$dir docker-archive://$out ` to pack the image

But maybe it would be more complicated than creating our own tools :)

Another point is regarding the way we pack the image. With `recursiveNix`, I think we would like to dynamically create the image in order to not have to duplicate layers in the Nix store. In this case, the image format in the Nix store could be the skopeo `dir` where each layer would be a link to the layer in the Nix store.
