From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Beginnings of a inboxer derivation
Date: Wed, 10 Jan 2018 20:31:25 +0000
Message-ID: <33720.patch.7940b5b7606f@nixpkgs.nixlore.dev>
In-Reply-To: <33720@nixpkgs.nixlore.dev>
References: <33720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33720/commits/7940b5b7606f4c9df2dd614a275092e932a51d5c
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/inboxer/default.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/inboxer/default.nix

diff --git a/pkgs/applications/networking/mailreaders/inboxer/default.nix b/pkgs/applications/networking/mailreaders/inboxer/default.nix
new file mode 100644
index 000000000000..0534b8b84725
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/inboxer/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, nodejs }:
+
+stdenv.mkDerivation rec {
+  name = "inboxer-${version}";
+  version = "1.0.0";
+
+  meta = with stdenv.lib; {
+    description = "Unofficial, free and open-source Google Inbox Desktop App";
+    homepage    = "https://denysdovhan.com/inboxer";
+    maintainers = [ maintainers.mgttlinger ];
+    license     = licenses.mit;
+    platforms   = [ "x86_64-linux" ];
+  };
+
+  src = fetchFromGitHub {
+    owner = "denysdovhan";
+    repo = "inboxer";
+    rev = "v${version}";
+    sha256 = "0mvkvsqc36y3r2lxa5f4rjrj2z5jxwadpcx585sdsx37ndi1z9m5";
+  };
+
+  buildInputs = [ nodejs ];
+
+  buildPhase = ''
+    npm install
+    npm test
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2074d9986eef..480e0f35b814 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2792,6 +2792,8 @@ with pkgs;
 
   inadyn = callPackage ../tools/networking/inadyn { };
 
+  inboxer = callPackage ../applications/networking/mailreaders/inboxer { };
+  
   inetutils = callPackage ../tools/networking/inetutils { };
 
   inform7 = callPackage ../development/compilers/inform7 { };
