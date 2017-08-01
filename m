From: "oforero" <oforero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support High Sierra on Darwin
Date: Tue, 01 Aug 2017 04:19:34 +0000
Message-ID: <27318.c319263479@nixpkgs.nixlore.dev>
In-Reply-To: <27318@nixpkgs.nixlore.dev>
References: <27318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27318#issuecomment-319263479
X-GitHub-Login: oforero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I am trying to move to Nix from homebrew, I was able to install nix with the link provided above, but I am unable to install stack because I get the same issues with libcoretls.

What I have tried:

* Clone the repository mentioned above, created a symlink at /.nix-defexpr pointing to the clone, checkout the darwin-high-sierra branch
* removed the nix-channel

Trying to install stack fails with what it seems to be the same issue related to the installer not working.

* nix-env -i stack
building path(s) ‘/nix/store/l04jzymp73pi0s9pyzfcyzxraxzld5ir-stdenv-darwin-boot-0’
dyld: Library not loaded: /usr/lib/system/libsystem_coretls.dylib
  Referenced from: /nix/store/49g980lqdsy92rji8bw3qlj7qk24a82f-bootstrap-tools/lib/libSystem.B.dylib
  Reason: image not found
builder for ‘/nix/store/dy6c63dza03ycfkjlc563ldsvrxjysrj-stdenv-darwin-boot-0.drv’ failed due to signal 6 (Abort trap: 6)

PS: Another thing I noticed is that it tries to install stack 1.4 instead of 1.5
