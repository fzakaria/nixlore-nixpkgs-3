From: "David Meister" <thedavidmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ledger-live-desktop: init at 1.9.1
Date: Thu, 06 Jun 2019 05:25:44 +0000
Message-ID: <62753.patch.659e3f7274ce@nixpkgs.nixlore.dev>
In-Reply-To: <62753@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753/commits/659e3f7274ce85d4e3db2f49764a9aba45cd854e
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/altcoins/ledger-live-desktop/default.nix

Co-Authored-By: Benjamin Hipple <bhipple@protonmail.com>
add preInstall and postInstall for ledger-live-desktop

updated longDescription for ledger-live-desktop

resolving feedback
---
 .../altcoins/ledger-live-desktop/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/altcoins/ledger-live-desktop/default.nix

diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
new file mode 100644
index 000000000000..40f29b7286e8
--- /dev/null
+++ b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
@@ -0,0 +1,44 @@
+{
+ stdenv,
+ appimage-run,
+ fetchurl,
+ runtimeShell,
+}:
+
+stdenv.mkDerivation rec {
+  github-user = "LedgerHQ";
+  pname = "ledger-live-desktop";
+  version = "1.9.1";
+
+  src = fetchurl {
+    url = "https://github.com/${github-user}/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
+    sha256 = "0b919ilvv3zi17fnzngnnmg28dxqlq0dvj3fdvb50kh3ibrhdcfz";
+  };
+
+  buildInputs = [ appimage-run ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+    cp $src $out/share/${pname}
+    echo "#!${runtimeShell}" > $out/bin/${pname}
+    echo "${appimage-run}/bin/appimage-run $out/share/${pname}" >> $out/bin/${pname}
+    chmod +x $out/bin/${pname} $out/share/${pname}
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = ''
+    The companion to your Ledger hardware wallet
+    Easily set up and manage your Ledger device
+    '';
+    homepage = https://www.ledger.com/live;
+    license = licenses.mit;
+    maintainers = with maintainers; [ thedavidmeister ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9235c30ffb8..01960f6bd8f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4385,6 +4385,8 @@ in
 
   leatherman = callPackage ../development/libraries/leatherman { };
 
+  ledger-live-desktop = callPackage ../applications/altcoins/ledger-live-desktop { };
+
   ledmon = callPackage ../tools/system/ledmon { };
 
   leela = callPackage ../tools/graphics/leela { };
