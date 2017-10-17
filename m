From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ckb: currently broken due to recent Qt5 changes
Date: Tue, 17 Oct 2017 18:18:40 +0000
Message-ID: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ckb` currently fails on startup with the following message:

    This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

    Reinstalling the application may fix this problem.

I believe it's looking for `libqxcb.so`, which is currently located at `/nix/store/kgvmhibzszc84p2ddzbhhsw54pdb8awh-qtbase-5.9.2-bin/lib/qt-5.9/plugins/platforms/libqxcb.so`.

`git bisect` revealed that this problem has been present since commit 6fa41788be7e020b5e551f7b89601cad2c277b12.

I've not been keeping up with the recent changes to Qt5 - **what's the most canonical way to fix this and allow `ckb` to find the `xcb` plugin again?**

### Steps to reproduce

    cd <nixpkgs>
    nix-build -A ckb
    result/bin/ckb

## Technical details

* System: 17.03.1862.ea06690f1f (Gorilla)
* Nix version: 1.11.14
* Nixpkgs version: master as of the time of writing (b304695c7fe616fa29f845af7597d4b419330b64)
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30519
