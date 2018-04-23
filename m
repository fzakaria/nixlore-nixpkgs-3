From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Mon, 23 Apr 2018 07:54:33 +0000
Message-ID: <38371.c383486801@nixpkgs.nixlore.dev>
In-Reply-To: <38371@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#issuecomment-383486801
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh Skopeo is not related to Nix. It is used by many others project to manipulate container images (Docker, OCI, ...) across container image registries. One advantages of Hocker is that each layer is stored in the Nix store. This means if several images shares the same layer, it only exists one time. This is not currently the case with our implementation of `pullImage`, but I would like to also provide this with Skopeo (it can pull layer one per one).
