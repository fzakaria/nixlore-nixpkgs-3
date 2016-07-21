From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixing ue4 package
Date: Thu, 21 Jul 2016 20:49:19 +0000
Message-ID: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to fix the Unreal Engine 4 package on the latest nixpkgs master (commit 3cc54bb). It looks like it was using a deprecated version of clang.

I changed clang to 3.6 (recommended for the latest ue4 release), changed the ue4 release version to 4.12.5, and updated the pkgs/games/ue4/cdn-deps.nix file with the shell script included with the derivation. The UE4Editor binary compiles, but it wants to link with libstdc++.so.6, but cannot do so properly (I assume because clang does not use libstdc++) and refuses to run. I tried linking with libstdc++ manually but I quickly run into malloc/free errors, which leads me to believe this conflicts with whatever C library clang is using. There are a number of pre-compiled third party binaries that come with ue4 that link with libstdc++, so I don't know if linking with libstdc++ can be avoided.

Does anyone think they can fix this package? I would appreciate it.

@puffnfresh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17162
