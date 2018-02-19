From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Document the makeTest length restriction
Date: Mon, 19 Feb 2018 11:19:31 +0000
Message-ID: <35173.patch.e0737aa8e39c@nixpkgs.nixlore.dev>
In-Reply-To: <35173@nixpkgs.nixlore.dev>
References: <35173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35173/commits/e0737aa8e39c9e5567375d9d29156a037b7cc33b
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 05b4f752da40..efcafbaa5554 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -78,6 +78,10 @@ rec {
     } @ t:
 
     let
+      # A standard store path to the vm monitor is built like this:
+      #   /tmp/nix-build-vm-test-run-$name.drv-0/vm-state-machine/monitor
+      # The max filename length of a unix domain socket is 108 bytes.
+      # This means $name can at most be 50 bytes long.
       maxTestNameLen = 50;
       testNameLen = builtins.stringLength name;
 
