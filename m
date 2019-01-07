From: "KireevArtur" <kireev.artur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ksh added
Date: Mon, 07 Jan 2019 14:22:16 +0000
Message-ID: <53564.patch.b0a3c17b0df5@nixpkgs.nixlore.dev>
In-Reply-To: <53564@nixpkgs.nixlore.dev>
References: <53564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53564/commits/b0a3c17b0df5ba9950fc52d2661c98d75d98b229
X-GitHub-Login: kaven96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/ksh/default.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/shells/ksh/default.nix

diff --git a/pkgs/shells/ksh/default.nix b/pkgs/shells/ksh/default.nix
new file mode 100644
index 000000000000..3f82390e7711
--- /dev/null
+++ b/pkgs/shells/ksh/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, meson, ninja, fetchFromGitHub, gcc-unwrapped, which, python }:
+
+with import <nixpkgs> {}; 
+
+stdenv.mkDerivation rec {
+  name = "ksh-${version}";
+  version = "93v";
+
+  src = fetchFromGitHub {
+    owner  = "att";
+    repo   = "ast";
+    rev    = "b8d88244ae87857e7bbd6da230ffbbc51165df70";
+    sha256 = "12kf14n8vz36hnsy3wp6lnyv1841p7hcq25y1d78w532dil69lx9";
+  };
+
+  nativeBuildInputs = [ meson ninja which python ];
+
+  meta = with stdenv.lib; {
+    description = "KornShell Command And Programming Language";
+    longDescription = ''
+      The KornShell language was designed and developed by David G. Korn at
+      AT&T Bell Laboratories. It is an interactive command language that
+      provides access to the UNIX system and to many other systems, on the
+      many different computers and workstations on which it is implemented. 
+    '';
+    homepage = http://www.kornshell.com/i;
+    license = licenses.cpl10;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
+
+  passthru = {
+    shellPath = "/bin/ksh";
+  };
+}
\ No newline at end of file
