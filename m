From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request for documentation on requireFile
Date: Fri, 03 Nov 2017 09:11:27 +0000
Message-ID: <31178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31178
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function `requireFile` is used in many expressions that require the user to manually intervene and download some dependencies into the nix store so that a build can complete. This usually happens when the license of the software appears to require confirmation of some license agreement, but it is not the same as the difference between unfree (cannot even hydra rebuild) and unfreeRedistributable (can do hydra builds and caching and perhaps in the future IPFS).

When using it it appears to require the usage of the command `nix-store --add-fixed sha256 ./file-that-was-downloaded`. This option is not documented either.

At very least these issues should be documented, the only info I found on this was previous commits and other issues on github.

If in the future there can be some sort of automation of these sorts of things, that would be cool!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31178
