From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue when writing a test
Date: Tue, 02 Jul 2019 13:11:03 +0000
Message-ID: <64142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64142
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

(asked on IRC)
I am trying to write a nixos test with 2 multihomed machines and the nixpkgs multipath TCP kernel but I systematically get an oom (out of memory) panic even though I tried on 2 different computers with 16GB ram.

Here is the full log of the test session:
https://paste.ubuntu.com/p/cSB2wTWCT5/

I intend to look into but if anyone has any hindsight I am happy to take any advice. Also I am curious if it oom's for others ? the test looks pretty simple

### Steps to reproduce

Get this nixpkgs (small fork of current nixos-unstable):
https://github.com/teto/nixpkgs/blob/nixos-unstable/nixos/tests/networking-mptcp.nix
and run
`nix build -f ./nixos/tests/networking-mptcp.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64142
