From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: auto upgrade doesn't work when there is more than one channel
Date: Sat, 01 Feb 2020 12:44:11 +0000
Message-ID: <79010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79010
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With two channels (unstable and stable because I need some stable version of some packages) the nixos-rebuild --upgrade updates only first channel and wipes out the rest. Then nixos-rebuild switch complains when you reference from configuration.nix the non-default channel.

I made my own systemd unit and timer to run nix-channel --update && nixos-rebuild switch which seems to work correctly.

(edited: just fixed few typos)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79010
