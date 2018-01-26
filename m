From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add fmod to pkgs.fmod
Date: Fri, 26 Jan 2018 02:40:31 +0000
Message-ID: <34279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34279
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When writting a derivation that requires fmod as a dependecy you can't just add fmod to the derivations inputs on the first line. That's becuase who ever added fmod to nixpkgs didn't do it correctly. 

Here is the fmod derivation that was added:
https://github.com/NixOS/nixpkgs/blob/1cb3831f1c64ad9b64db1565572b9c737bae0707/pkgs/games/zandronum/fmod.nix

However, this person didn't add fmod to pkgs.fmod, and instead does an explicit callPackage to add to scope it like this:
https://github.com/NixOS/nixpkgs/blob/1cb3831f1c64ad9b64db1565572b9c737bae0707/pkgs/games/zandronum/default.nix#L8

In my opinion this is an oversight that should be fixed up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34279
