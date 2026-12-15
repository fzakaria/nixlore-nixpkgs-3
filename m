From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octodns-providers.bind: Fix TLSA record fixture
Date: Tue, 15 Dec 2026 16:27:07 +0000
Message-ID: <602844.patch.1695ec17c7b1@nixpkgs.nixlore.dev>
In-Reply-To: <602844@nixpkgs.nixlore.dev>
References: <602844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602844/commits/1695ec17c7b1f104f9098bb733dda1446dc5f6dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ab896fa27abf2db234830d23c3f2d892cff4d28)
---
 pkgs/by-name/oc/octodns/providers/bind/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
index 92b458166aa7..7afc5e34442a 100644
--- a/pkgs/by-name/oc/octodns/providers/bind/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/bind/package.nix
@@ -28,6 +28,13 @@ buildPythonPackage rec {
       url = "https://github.com/octodns/octodns-bind/commit/9393bc013d6bfaa1258f34e484f09f5c6306d477.patch";
       hash = "sha256-BHKS5kci265xvoaMZ0fN7bir2I9mpS15muq4fWg7ruk=";
     })
+    # Fix invalid TLSA record fixture
+    (fetchpatch {
+      name = "octodns-bind-pull-120.patch";
+      url = "https://github.com/octodns/octodns-bind/commit/d4b0c2124224c52b18e93d81f81785093e1f204f.patch";
+      hash = "sha256-TDwJt7+WnxYDysIQsL8uwnxIteSyvsBctLLmXNXGV40=";
+      includes = [ "tests/zones/*" ];
+    })
   ];
 
   build-system = [
