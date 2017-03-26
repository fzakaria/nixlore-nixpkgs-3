From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Shrink GCE bootstrap image to minimum size, and auto-expand it to actual size on first boot.
Date: Sun, 26 Mar 2017 17:30:59 +0000
Message-ID: <24360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24360
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The standard nixops GCE image is outdated (16.03) and too big (100G). The latter means that nixops deployments can't make use of the free tier that GCP introduced this month, which gives 30GB disk space for free. See https://github.com/NixOS/nixops/issues/590
 
###### Things done
I used nixos/maintainers/scripts/gce/create-gce.sh to build an image. I brought it up on GCE to see whether it boots and root disk resizing works, and from my testing it does. I had to cherry-pick this into my build repository https://github.com/NixOS/nixpkgs/pull/24143 otherwise QEMU fails when building the image.

- [ ] Tested using sandboxing
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24360
base-commit: 50adc53207cc7c5697d8c7581222d5c1cbe73b2b
