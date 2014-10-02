From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement a simple way to hook into local credential stores
Date: Thu, 02 Oct 2014 05:01:09 +0000
Message-ID: <4367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4367
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this can be done in nixpkgs or has to be in nix, but I recently added a `fetchadc` (#4327) fixed-output function that retrieves files from the Apple official developer download site. To use it, you need to put credentials into your `config` though, and seeing passwords in a cleartext file makes me feel icky. On Mac OS, it's not hard to use the `security` tool (which is bundled with Mac OS but I conveniently also added to nixpkgs recently in #4326) to look up credentials in the systemwide keychain, which doesn't seem bad to use in a fixed-output derivation, but I don't know how best to hook that into a function that someone could call in their `confix.nix`. Whatever it ends up being, I assume something similar could be done on linux.

This also seems tangentially related to NixOS/nix#329, although I don't envision the credentials ever making it into the store.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4367
