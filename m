From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change to assert instead of grep
Date: Tue, 03 Dec 2019 22:08:38 +0000
Message-ID: <74943.patch.e089ff401d41@nixpkgs.nixlore.dev>
In-Reply-To: <74943@nixpkgs.nixlore.dev>
References: <74943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74943/commits/e089ff401d4177281e2f28e0aa46f1ff70c8c638
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
index 0b27fcb87283..8cdf1ca52725 100644
--- a/nixos/tests/gnome3.nix
+++ b/nixos/tests/gnome3.nix
@@ -46,7 +46,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       machine.wait_for_unit("default.target", "alice")
 
       # Check that logging in has given the user ownership of devices.
-      machine.succeed("getfacl -p /dev/snd/timer | grep -q alice")
+      assert "alice" in machine.succeed("getfacl -p /dev/snd/timer")
 
       # Wait for the wayland server
       machine.wait_for_file("/run/user/1000/wayland-0")
