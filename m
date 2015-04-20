From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: adds Net::Netmask and String::Random perl modules
Date: Mon, 20 Apr 2015 09:46:16 +0000
Message-ID: <7477.patch.0dc18ce32905@nixpkgs.nixlore.dev>
In-Reply-To: <7477@nixpkgs.nixlore.dev>
References: <7477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7477/commits/0dc18ce32905ff05589cd962922671db4c296fff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0c86204cfd23..a6949541dd06 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -6945,6 +6945,14 @@ let self = _self // overrides; _self = with self; {
     propagatedBuildInputs = [ pkgs.pkgconfig pkgs.dbus XMLTwig ];
   };
 
+  NetNetmask = buildPerlPackage {
+    name = "Net-Netmask-1.9021";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/N/NL/NLNETLABS/Net-Netmask-1.9021.tar.gz;
+      sha256 = "146wd6vkm8nvfcbddyrr6xfmj0zzs6jq9va95v112mblhy88qycq";
+    };
+  };
+
   NetDNS = buildPerlPackage {
     name = "Net-DNS-0.74";
     src = fetchurl {
@@ -8461,6 +8469,14 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  StringRandom = buildPerlPackage {
+    name = "String-Random-0.20";
+    src = fetchurl {
+      url = mirror://cpan/authors/id/R/RO/ROSCH/String-Random-0.20.tar.gz;
+      sha256 = "01gjd13lnjv3niv08g8jppghydgd2m3v4i23r4i0rfnhbzama8i3";
+    };
+  };
+
   StringShellQuote = buildPerlPackage {
     name = "String-ShellQuote-1.04";
     src = fetchurl {
