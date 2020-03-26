From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] discourse-mail-receiver: init at 4.0.1
Date: Thu, 26 Mar 2020 18:04:44 +0000
Message-ID: <83438.patch.13d844776473@nixpkgs.nixlore.dev>
In-Reply-To: <83438@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438/commits/13d8447764732952f580ceadef2b30ca42275c76
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/discourse/mail-receiver.nix      | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/servers/web-apps/discourse/mail-receiver.nix

diff --git a/pkgs/servers/web-apps/discourse/mail-receiver.nix b/pkgs/servers/web-apps/discourse/mail-receiver.nix
new file mode 100644
index 000000000000..6df5a6b5716d
--- /dev/null
+++ b/pkgs/servers/web-apps/discourse/mail-receiver.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, ruby
+, makeWrapper
+}:
+stdenv.mkDerivation rec {
+  pname = "mail-receiver";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "discourse";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "17rqvj0z5fy928wx0pmdnay89f24y0gjrj215bjpfy2lnf5n5h67";
+  };
+
+  buildInputs = [ makeWrapper ];
+  dontBuild = true;
+
+  postPatch = ''
+    substituteInPlace discourse-smtp-fast-rejection \
+      --replace "require 'mail_receiver/fast_rejection'" \
+                "require_relative '../lib/mail_receiver/fast_rejection'" \
+      --replace "/etc/postfix/" \
+                "/var/lib/discourse/"
+
+    substituteInPlace receive-mail \
+      --replace "require 'mail_receiver/discourse_mail_receiver'" \
+                "require_relative '../lib/mail_receiver/discourse_mail_receiver'" \
+      --replace "/etc/postfix/" \
+                "/var/lib/discourse/"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -a lib $out/
+    cp discourse-smtp-fast-rejection receive-mail $out/bin
+    wrapProgram $out/bin/discourse-smtp-fast-rejection --prefix PATH : ${ruby}/bin
+    wrapProgram $out/bin/receive-mail --prefix PATH : ${ruby}/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/discourse/mail-receiver/";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sorki ];
+    # XXX: this is not explicitely stated in repo, ask upstream
+    license = licenses.gpl2;
+    description = "Discourse mail receiver Postfix helpers";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c399a02d7252..437e37f9a930 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1690,6 +1690,7 @@ in
   h = callPackage ../tools/misc/h { };
 
   discourse = callPackage ../servers/web-apps/discourse { };
+  discourse-mail-receiver = callPackage ../servers/web-apps/discourse/mail-receiver.nix { };
 
   discount = callPackage ../tools/text/discount { };
 
