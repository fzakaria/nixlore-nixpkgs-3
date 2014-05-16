From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] add explanation for LD_LIBRARY_PATH in primusrun
Date: Fri, 16 May 2014 07:46:36 +0000
Message-ID: <2669.patch.feb398d184f6@nixpkgs.nixlore.dev>
In-Reply-To: <2669@nixpkgs.nixlore.dev>
References: <2669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2669/commits/feb398d184f648196552d8819864f2fd150d85ab
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/primus/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/X11/primus/default.nix b/pkgs/tools/X11/primus/default.nix
index 35649fcee699..70ea975d015e 100644
--- a/pkgs/tools/X11/primus/default.nix
+++ b/pkgs/tools/X11/primus/default.nix
@@ -1,3 +1,8 @@
+# For a 64bit + 32bit system the LD_LIBRARY_PATH must contain both the 32bit and 64bit primus
+# libraries. Providing a different primusrun for each architecture does not work as expected. Using
+# steam under wine, for instance, can involve both 32bit and 64bit process. All of which inherit the
+# same LD_LIBRARY_PATH.
+# Other distributions do much the same.
 { stdenv
 , primusLib
 , writeScript
