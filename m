From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.cryptpad: use containers
Date: Fri, 18 Dec 2026 14:53:19 +0000
Message-ID: <604241.patch.4f03a8ba49b5@nixpkgs.nixlore.dev>
In-Reply-To: <604241@nixpkgs.nixlore.dev>
References: <604241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604241/commits/4f03a8ba49b564d4192c2947b645b4a3b44d4e7a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the cryptpad NixOS test in a container rather than a fully-fledged
VM.  This permits the test to be run on a system that doesn't support
KVM, as well as being quicker and having a smaller closure.
---
 nixos/tests/cryptpad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/cryptpad.nix b/nixos/tests/cryptpad.nix
index f18649dd4af7..94d4a2450489 100644
--- a/nixos/tests/cryptpad.nix
+++ b/nixos/tests/cryptpad.nix
@@ -61,7 +61,7 @@ in
     maintainers = [ martinetd ];
   };
 
-  nodes.machine = {
+  containers.machine = {
     environment.systemPackages = [
       pkgs.firefox-unwrapped
     ];
