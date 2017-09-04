From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for Zulu on AArch64
Date: Mon, 04 Sep 2017 14:57:50 +0000
Message-ID: <28977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28977
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Now that NixOS supports AArch64 (IE on the Raspberry Pi 3) I'd like to use Zulu. However, the existing derivation only supports x86 based systems. 

### Steps to reproduce
`nix-env -i zulu` on a AArch64 bit system. 


## Technical details

I've managed to make the package install by changing and hardcoding some values in the existing derivation (https://github.com/NixOS/nixpkgs/blob/740d76371e6c1c76bae4801fc5b736a796c1ebbe/pkgs/development/compilers/zulu/default.nix#L80) however I'm not proficient enough in the Nix language to build a solution for all existing platforms. 

Zulu supports Arm 32bit with hard and soft float as well as aarch64 (see https://www.azul.com/downloads/zulu-embedded/) however I'm not sure how to change the existing derivation to detect the arch properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28977
