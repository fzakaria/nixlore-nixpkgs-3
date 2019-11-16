From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CF: don't build swift-corefoundation anymore on Hydra
Date: Sat, 16 Nov 2019 13:56:21 +0000
Message-ID: <73501.patch.f61029e03eae@nixpkgs.nixlore.dev>
In-Reply-To: <73501@nixpkgs.nixlore.dev>
References: <73501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73501/commits/f61029e03eaee9ac15412d48effd4071950c6c7c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails almost every time. Sometimes, after a restart it does build but
not always. To reduce the noise from this failure and all its reverse
dependencies, let's not build it anymore on Hydra.

https://github.com/NixOS/nixpkgs/issues/72146
---
 pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
index 6f7caa8ec02c..eaea0644e1dc 100644
--- a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
+++ b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
@@ -90,4 +90,8 @@ stdenv.mkDerivation {
       ln -s Versions/Current/$i $base/$i
     done
   '';
+
+  meta = {
+    hydraPlatforms = []; # Do not build at hydra.nixos.org because it almost consistently fails to do so https://github.com/NixOS/nixpkgs/issues/72146
+  };
 }
