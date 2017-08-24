From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Handle Terraform plugins in a first-class manner
Date: Thu, 24 Aug 2017 15:27:43 +0000
Message-ID: <28537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28537
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Now that Terraform 0.10 has been released, it includes a mini "package manager of its own", and downloads its plugins on the fly. That reduces determinism (Nix doesn't control what ends up on your system), can potentially have incompatibilities with the host system (most plugins are static binaries but don't have to be, and if they ever reference ld.so in a common location, they'll break on NixOS), and will break on deployments that can't hit the internet.

It would be nice instead to package the Terraform plugins independently, so we can build them from source (and patch as needed, of course), and so we can have something like `terraform.withPlugins` function, like we do in many other similar situations.

cc @zimbatm @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28537
