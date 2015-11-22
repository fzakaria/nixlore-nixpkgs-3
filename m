From: "anicole" <anicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] KeePass: add plugin support; include keefox
Date: Sun, 22 Nov 2015 19:19:16 +0000
Message-ID: <11206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11206
X-GitHub-Login: anicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I started playing with NixOS recently and I've tried to add keefox (http://keefox.org/) to nixpkgs. After multiple attempts I still worry if my approach is acceptable, and after reading contributing notes in the manual I still worry whether I'm requesting a pull correctly, but hopefully I won't cause too much trouble :)
#### Why this is so complicated:

Keefox has two parts: a browser add-on and a KeePass plugin.

KeePass looks for plugins in directory containing KeePass.exe; AFAIU, on NixOS it meant effectively no plugin support. The first approach I had working was to modify keepass derivation to copy plugin to that directory if configuration flag was enabled - this worked, but coupled app to plugin tightly in repository.

I discovered buildEnv, but KeePass.exe would need to copied to the resulting environment rather than linked for the correct directory to be searched. Additionally, compiler is required at runtime for the plugin to be compiled during loading. Most probably this could have been overcome with more complex layering and specific copying. I wanted to avoid patching keepass (would addition of environmental variable for search path be a potential security issue?), but in the end, that's what is done - paths to plugins are hardcoded into the nix store. I hope the result is cleaner.

The patch is inline and makes whitespace significant. I could not work out how to move patch to files and not get errors :(
#### Merging

I use 15.09 stable nixos channel, and I **have tested** my changes by building keepass with and without keefox using nix-env, on user account, without mono in path. The pull request is against master, as stated in manual; I **haven't** tested nixpkgs master. I wonder if I should do a pull against release/15.09 instead?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11206
base-commit: e0f6dc36c9613f2708da99e4c3965b2311187b29
