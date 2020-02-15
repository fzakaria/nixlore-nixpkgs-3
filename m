From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests/imperative containers: add restart test
Date: Sat, 15 Feb 2020 08:51:26 +0000
Message-ID: <80169.patch.f940087c69bc@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169/commits/f940087c69bc877e9779b12eccb837d2ef720d2b
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-imperative.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 61df74042cb3..2b7ea9552810 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -91,6 +91,9 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       with subtest("Start one of them"):
           machine.succeed(f"nixos-container start {id1}")
 
+      with subtest("Perform atomic restart"):
+          machine.succeed(f"systemctl restart container@{id1}")
+
       with subtest("Execute commands via the root shell"):
           assert "Linux" in machine.succeed(f"nixos-container run {id1} -- uname")
 
