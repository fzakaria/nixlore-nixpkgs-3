From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Preserve environment variables from base image in Docker buildImage
Date: Mon, 19 Nov 2018 08:31:28 +0000
Message-ID: <50690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50690
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Normal Dockerfiles preserve the `config.Env` setting from the image they're based upon. This change makes the `dockerTools` `buildImage` command work the same way: if building on a `fromImage`, extract the environment variables setting and prepend it to the new image's setting.

For reference: the [Docker image spec](https://github.com/moby/moby/blob/master/image/spec/v1.2.md#docker-image-specification-v120)

###### Things done

I've tested building images with this on my local machine. Most of the steps below don't seem applicable and I'm not sure how `dockerTools` is tested.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50690
base-commit: 0925c482c8378e8a6a8724edc6596ea60f90a113
