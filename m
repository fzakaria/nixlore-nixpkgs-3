From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Mon, 29 Feb 2016 04:23:12 +0000
Message-ID: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `default.nix` is generated using [go2nix](https://github.com/kamilchm/go2nix) and applying a couple of patches to make the SQLite support configurable and wrapping the program.

Gogs behavior is a bit modified by the wrapper program because original Gogs is impure (it expects to be run **only** in its source Git repository and needs to be able to write files inside. To avoid this, I define the `GOGS_WORK_DIR` to be the CWD if not defined, and `cd` inside this directory before executing Gogs (if Gogs is not run from inside the `GOGS_WORK_DIR`, some parts still rely on the CWD to be the work directory).

Also the `public` and `templates` directories from the Go package directory are symlinked inside the work directory since Gogs expect them to be here.

This PR comes with a maintenance script, `update-gogs-definition`, that is basically doing an impure `go get` of chosen Gogs revision and its dependencies, and runs go2nix over this tree (plus some specific patches).

For information, I also have a [WIP NixOS module integration for Gogs](https://github.com/valeriangalliat/gogs-nixos/blob/master/module.nix) but I'll add it later, or in another PR, once I'm done with it.
###### Dependencies

I'm not sure about the way dependencies are handled here. It's plain go2nix but it's not making those dependencies shareable... but it would be a huge work to go through those 46 dependencies, and convert them in `nixpkgs.goPackages` format, see if they exist already and in a compatible version or add the definition, and requiring to manually recreate the dependency graph.

I'd really like some input about the manner to handle this.
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
  - Builds on OSX but the `update-gogs-definition` script does not work because `go get` on OSX in unable to verify the certificates of gopkg.in and I couldn't find a way to fix this.
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13566
base-commit: fd5bbdb4363cbd2935b0d5a37c4e7355f45e61a4
