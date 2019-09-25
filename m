From: "Kaushik Chakraborty" <git@kaushikc.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulip-desktop: init at 4.0.0
Date: Wed, 25 Sep 2019 16:44:10 +0000
Message-ID: <69423.patch.80641ef859e9@nixpkgs.nixlore.dev>
In-Reply-To: <69423@nixpkgs.nixlore.dev>
References: <69423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69423/commits/80641ef859e95155e3d4eff18033e0374bfe7782
X-GitHub-Login: kaychaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../zulip-desktop/default.nix                 | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e5138497ef9..b7862364637e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3254,6 +3254,12 @@
     email = "info+nix@chmist.com";
     name = "karolchmist";
   };
+  kaychaks = {
+    email = "git@kaushikc.org";
+    github = "kaychaks";
+    githubId = 648615;
+    name = "Kaushik Chakraborty";
+  };
   kazcw = {
     email = "kaz@lambdaverse.org";
     github = "kazcw";
diff --git a/pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix b/pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix
new file mode 100644
index 000000000000..229215397d05
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/zulip-desktop/default.nix
@@ -0,0 +1,71 @@
+{ appimageTools, stdenv, fetchurl, unzip } :
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  plat = {
+    "x86_64-linux" = "-x86_64";
+    "x86_64-darwin" = "";
+  }.${system};
+
+  sha256 = {
+    "x86_64-linux" = "1pni02mb5bvwx3k45vd6ga269ghdl633gjklyslai24rrhp16h9z";
+    "x86_64-darwin" = "1x2gxixir766670b5iglcgzbzmjap1k0n0nhpjhkqvn2ngs8fzq4";
+  }.${system};
+
+  archive_fmt = if system == "x86_64-darwin" then "zip" else "AppImage";
+
+  pname = "zulip-desktop";
+  imageName = "Zulip";
+  version = "4.0.0";
+  executablename = "${imageName}-${version}${plat}";
+
+  src = fetchurl {
+    url = "https://github.com/zulip/${pname}/releases/download/v${version}/${executablename}.${archive_fmt}";
+    inherit sha256;
+  };
+
+  appimageContents = if !stdenv.isDarwin then
+  appimageTools.extractType2 {
+    name = executablename;
+    inherit src;
+  } else {};
+
+  meta = with stdenv.lib; {
+    description = "Desktop client for Zulip";
+    longDescription = ''
+      Zulip is a powerful, open source group chat application that combines the immediacy of real-time chat with the productivity benefits of threaded conversations.
+    '';
+    homepage = https://zulipchat.com/;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kaychaks ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+
+in {
+  deriv = if stdenv.isDarwin then
+    stdenv.mkDerivation {
+      inherit pname version src meta;
+      buildInputs = [ unzip ];
+      installPhase = ''
+        mkdir -p "$out/Applications/"
+        unzip ${src} -d "$out/Applications/"
+        chmod +x "$out/Applications/${imageName}.app/Contents/MacOS/${imageName}"
+      '';
+    }
+    else
+      appimageTools.wrapType2 rec {
+        name = executablename;
+        inherit src meta;
+
+
+        extraInstallCommands = ''
+          mv $out/bin/${executablename} $out/bin/${pname}
+          install -m 444 -D ${appimageContents}/zulip.desktop $out/share/applications/zulip.desktop
+          install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/zulip.png \
+          $out/share/icons/hicolor/512x512/apps/zulip.png
+          substituteInPlace $out/share/applications/zulip.desktop \
+          --replace 'Exec=AppRun' 'Exec=${pname}'
+        '';
+      };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d333251dd4df..508db3fce9ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24884,4 +24884,5 @@ in
 
   wifi-password = callPackage ../os-specific/darwin/wifi-password {};
 
+  zulip-desktop = callPackage ../applications/networking/instant-messengers/zulip-desktop { };
 }
