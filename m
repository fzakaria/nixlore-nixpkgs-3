From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gogs: avoid creating symlinks each run
Date: Mon, 02 Oct 2017 20:06:37 +0000
Message-ID: <30030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30030
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently gogs will create symlinks to its static data each run. It does so because there wasn't any way to define where gogs needed to find the static data and looked in its current directory.

Now `STATIC_ROOT_PATH` was introduced which allows setting the path where to find the static content. This PR makes use of that setting for the gogs module while also removing the creation of symlinks in the gogs wrapper.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested using: https://gist.github.com/bobvanderlinden/0c6914310f56a691cb12e00c8bca7059

Fixes #27866

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30030
base-commit: 6dc9d21cc8675becf323159d5f3880075550c098
