From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A way to build updated VMs for other distros
Date: Wed, 03 Feb 2016 18:58:24 +0000
Message-ID: <12807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12807
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/vm/default.nix, we have some lovely code to build deterministic VMs against the initial releases of a bunch of major distros.

Unfortunately, a lot of them go and update packages in e.g., http://vault.centos.org/6.5/updates/x86_64/repodata/ which changes in place. Short of mirroring their entire repositories, I don't know how best to address the question of getting a reasonably up-to-date version of a distro in a deterministic manner, but I'm hoping that someone else will have ideas.

The context for this is using Nix to build VM (and container) images for purposes other than testing the Nix installers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12807
