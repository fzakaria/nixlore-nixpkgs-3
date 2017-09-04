From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix git subcommands reach out to $PATH with great impurity!
Date: Mon, 04 Sep 2017 17:29:22 +0000
Message-ID: <28986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28986
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, if I run `nix-env -iA nixpkgs.gitFull`, then `git` is the Nix version, but due to how Git farms out its work to `git-*` subcommands, it actually uses my host git for most of the work it does.

I noticed this on a brand new Darwin VM, which visually prompts to install the command-line tools if you try to use any of them (like `git`). To avoid installing the CLT, I installed `gitFull` and `which git` shows the one in my Nix profile, but `git X` still prompts to launch the CLT.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28986
