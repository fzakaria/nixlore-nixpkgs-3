From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Sat, 21 Nov 2015 23:20:13 +0000
Message-ID: <11156.c158690018@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158690018
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright... I've finally managed to get something from the docker library hub written in nix. I started from something simple, redis.

So this is the dockerfile: https://github.com/docker-library/redis/blob/8929846148513a1e35e4212003965758112f8b55/3.0/Dockerfile
And this is our nix expression (still missing the gosu entrypoint): https://github.com/NixOS/nixpkgs/blob/f5412cfc12d93c4bf9a8750bba90e4fcd7f3552f/pkgs/top-level/docker-library.nix#L29

Also it's possible to `redis.override { fromImage = utils; }`, which makes it easy to create containers for production or for development.

That opens up to `pkgs/top-level/docker-library.nix`, hence `pkgs.dockerLibrary`. However we probably won't enable those for hydra.

Note that `runAsRoot` runs in a linux vm, so it requires kvm, and uses overlayfs, which is the only simple "union" fs available by default in our kernel. It's still not complete as the instrumentation doesn't take in account deleted files, but that's easy to do.

**TODO**:
- [x] Short term: use `tarsum` instead of our `nix-hash`. Our `nix-hash` works on directory but we need to sum the layer.tar.
- [x] Short term: export an image to a single tarball, i.e. `docker export` -> `exportImage`.
- [x] Short term: take in account deleted files when using overlayfs.
- [ ] Long term: add instrumentation to manipulate tarballs. Most of docker impure commands are useradd, creating root files, ecc., which with some tooling they may be done by tweaking directly the layer.tar instead of the filesystem, thus avoiding even the kvm, making it fully pure.
