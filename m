From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-store --verify --check-contents
Date: Wed, 21 Jun 2017 13:12:03 +0000
Message-ID: <26744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26744
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, I have the following.

`$ nix-store --verify --check-contents
reading the Nix store...
checking path existence...
checking hashes...
path ‘/nix/store/np983hlqns3f86vyh710jcfg9hl1baqn-python3-3.5.2’ was modified! expected hash ‘eeb18478c3f2d82316237e0ffbed7d4099a23c8798efab1580e5cd391a123b8c’, got ‘af9bfe9e053f2d335c94f4bb402694da8c28c4e203029dc9786c1defa144053e’
warning: not all errors were fixed
`

In his thesis, E.Dolstra mentions that the valid paths are fixed and contents should not change. To verify this, he suggests the above command. 

In my particular case, nix-store reports an abnormality. Therefore, here are a few questions:

- Does this mean that somehow python got modified and it is no longer a valid path?
- How can someone find out the alteration? (ie build it again/diff?)
- How to evaluate security implications of this?

Thnx for the explanation, much appreciated.
Best,
evrim.

## Technical details

* System:  17.03.1316.412b0a17aa (Gorilla)
`$ nix-store --version
nix-store (Nix) 1.11.10`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26744
