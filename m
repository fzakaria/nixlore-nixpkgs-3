From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] KDE5 Plasma 5.6.3 -> 5.6.4
Date: Sat, 14 May 2016 12:41:55 +0000
Message-ID: <15453.patch.9bb021898ea6@nixpkgs.nixlore.dev>
In-Reply-To: <15453@nixpkgs.nixlore.dev>
References: <15453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15453/commits/9bb021898ea6374dfee1abe2a71af0a3adfc9cee
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma-5.6/fetchsrcs.sh   |   2 +-
 .../0001-qt-5.5-QML-import-paths.patch        |  26 +-
 pkgs/desktops/kde-5/plasma-5.6/srcs.nix       | 334 +++++++++---------
 3 files changed, 182 insertions(+), 180 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma-5.6/fetchsrcs.sh b/pkgs/desktops/kde-5/plasma-5.6/fetchsrcs.sh
index 93f58373ca29..adb61ceeab0f 100755
--- a/pkgs/desktops/kde-5/plasma-5.6/fetchsrcs.sh
+++ b/pkgs/desktops/kde-5/plasma-5.6/fetchsrcs.sh
@@ -4,7 +4,7 @@
 set -x
 
 # The trailing slash at the end is necessary!
-RELEASE_URL="http://download.kde.org/stable/plasma/5.6.3/"
+RELEASE_URL="http://download.kde.org/stable/plasma/5.6.4/"
 EXTRA_WGET_ARGS='-A *.tar.xz'
 
 mkdir tmp; cd tmp
diff --git a/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/0001-qt-5.5-QML-import-paths.patch b/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/0001-qt-5.5-QML-import-paths.patch
index ead7452daa84..ca85119e97f0 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/0001-qt-5.5-QML-import-paths.patch
+++ b/pkgs/desktops/kde-5/plasma-5.6/plasma-desktop/0001-qt-5.5-QML-import-paths.patch
@@ -1,17 +1,17 @@
-From 7c379686def9f15be1aa8fa4b5358124f7ed57c6 Mon Sep 17 00:00:00 2001
-From: Thomas Tuegel <ttuegel@gmail.com>
-Date: Mon, 19 Oct 2015 18:45:36 -0500
-Subject: [PATCH 1/3] qt-5.5 QML import paths
+From a91568d7c6635f4d66bb4e8ebaf2666c24980312 Mon Sep 17 00:00:00 2001
+From: Frederik Rietdijk <fridh@fridh.nl>
+Date: Sat, 14 May 2016 12:54:27 +0200
+Subject: [PATCH] qml import paths
 
 ---
  applets/pager/package/contents/ui/main.qml              | 2 +-
  containments/desktop/package/contents/ui/FolderView.qml | 2 +-
- containments/desktop/package/contents/ui/main.qml       | 2 +-
+ containments/desktop/package/contents/ui/main.qml       | 4 ++--
  containments/panel/contents/ui/main.qml                 | 2 +-
- 4 files changed, 4 insertions(+), 4 deletions(-)
+ 4 files changed, 5 insertions(+), 5 deletions(-)
 
 diff --git a/applets/pager/package/contents/ui/main.qml b/applets/pager/package/contents/ui/main.qml
-index 0c367c6..c9a82be 100644
+index b8eb8a6..fad3f69 100644
 --- a/applets/pager/package/contents/ui/main.qml
 +++ b/applets/pager/package/contents/ui/main.qml
 @@ -23,7 +23,7 @@ import org.kde.plasma.components 2.0 as PlasmaComponents
@@ -24,7 +24,7 @@ index 0c367c6..c9a82be 100644
  MouseArea {
      id: root
 diff --git a/containments/desktop/package/contents/ui/FolderView.qml b/containments/desktop/package/contents/ui/FolderView.qml
-index 578ec87..04e088c 100644
+index ced3507..6073545 100644
 --- a/containments/desktop/package/contents/ui/FolderView.qml
 +++ b/containments/desktop/package/contents/ui/FolderView.qml
 @@ -27,7 +27,7 @@ import org.kde.plasma.extras 2.0 as PlasmaExtras
@@ -37,20 +37,22 @@ index 578ec87..04e088c 100644
  Item {
      id: main
 diff --git a/containments/desktop/package/contents/ui/main.qml b/containments/desktop/package/contents/ui/main.qml
-index 422e8f7..3c8906e 100644
+index a438b74..b907a36 100644
 --- a/containments/desktop/package/contents/ui/main.qml
 +++ b/containments/desktop/package/contents/ui/main.qml
-@@ -29,7 +29,7 @@ import org.kde.kquickcontrolsaddons 2.0 as KQuickControlsAddons
+@@ -30,8 +30,8 @@ import org.kde.kquickcontrolsaddons 2.0 as KQuickControlsAddons
  
  import org.kde.private.desktopcontainment.desktop 0.1 as Desktop
  
 -import "LayoutManager.js" as LayoutManager
+-import "FolderTools.js" as FolderTools
 +import "../code/LayoutManager.js" as LayoutManager
++import "../code/FolderTools.js" as FolderTools
  
  DragDrop.DropArea {
      id: root
 diff --git a/containments/panel/contents/ui/main.qml b/containments/panel/contents/ui/main.qml
-index bad6ba0..b1fc331 100644
+index 4d71c6e..337c356 100644
 --- a/containments/panel/contents/ui/main.qml
 +++ b/containments/panel/contents/ui/main.qml
 @@ -25,7 +25,7 @@ import org.kde.plasma.components 2.0 as PlasmaComponents
@@ -63,5 +65,5 @@ index bad6ba0..b1fc331 100644
  DragDrop.DropArea {
      id: root
 -- 
-2.6.3
+2.8.0
 
diff --git a/pkgs/desktops/kde-5/plasma-5.6/srcs.nix b/pkgs/desktops/kde-5/plasma-5.6/srcs.nix
index 288378771e50..76b5befacdee 100644
--- a/pkgs/desktops/kde-5/plasma-5.6/srcs.nix
+++ b/pkgs/desktops/kde-5/plasma-5.6/srcs.nix
@@ -3,339 +3,339 @@
 
 {
   bluedevil = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/bluedevil-5.6.3.tar.xz";
-      sha256 = "1x8rdsk2jhx01pfw5d74ks2240w9pky7c38rwb84w18l3w1mrq6q";
-      name = "bluedevil-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/bluedevil-5.6.4.tar.xz";
+      sha256 = "043damq5pgalrv77rggcwkvhvxkdpmzhq022zga7nvbzv58hygk0";
+      name = "bluedevil-5.6.4.tar.xz";
     };
   };
   breeze = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/breeze-5.6.3.tar.xz";
-      sha256 = "191pkbkn1hb1c2k7f5y8x2wm99p4v2rm74jk1ygqk72bh8wpc9zx";
-      name = "breeze-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/breeze-5.6.4.tar.xz";
+      sha256 = "184fkv6wda3g0fcmvnzck1vz7vmiin9zsgi3lycrnhf8bwmdp88x";
+      name = "breeze-5.6.4.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/breeze-grub-5.6.3.tar.xz";
-      sha256 = "0i4kxjw8rmp3y40z10yyc792kbvyai9pxd4lva24bilzsh3x2g5c";
-      name = "breeze-grub-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/breeze-grub-5.6.4.tar.xz";
+      sha256 = "0ccc1r7gmfgv5hbd2lvy8qmkmnfsxywax136i0813bjnc3nmvmpy";
+      name = "breeze-grub-5.6.4.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/breeze-gtk-5.6.3.tar.xz";
-      sha256 = "0yr20v5b0hq4jicfx8lxmy23znqwf3d87hz88qiizjiad4fyy4ca";
-      name = "breeze-gtk-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/breeze-gtk-5.6.4.tar.xz";
+      sha256 = "07y5vpikp2q0knmf86m5hzg8dl7a05zlcmd56mg655b9vijkn7sp";
+      name = "breeze-gtk-5.6.4.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/breeze-plymouth-5.6.3.tar.xz";
-      sha256 = "0gkiwravkpxwk9r6l0mzjyr5hc9fpj1d6l5a0i755q7m80h1dahk";
-      name = "breeze-plymouth-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/breeze-plymouth-5.6.4.tar.xz";
+      sha256 = "1vdxbl4mkdmac9i1wnnlsfpx35n6qzymjkjm3zmxa5saxdwv6w0f";
+      name = "breeze-plymouth-5.6.4.tar.xz";
     };
   };
   discover = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/discover-5.6.3.tar.xz";
-      sha256 = "1rpn22xjabsaakqgdsx0vz4h0v40l8ssfrjqahpj95axs14zi2gg";
-      name = "discover-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/discover-5.6.4.tar.xz";
+      sha256 = "0l9rp77hm8gbih7qkr8j1nf37mymysbyjj9nxx3ilgv3dac1x6lb";
+      name = "discover-5.6.4.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kactivitymanagerd-5.6.3.tar.xz";
-      sha256 = "0zs3z4r27iiqz3wjsv09ik3h45g2f08y1p3mr1ihiss07qgknbz6";
-      name = "kactivitymanagerd-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kactivitymanagerd-5.6.4.tar.xz";
+      sha256 = "0xpy392w0xcssabblkw3q7gv9ajn1725i0q5lm3xzrl0x0iq3h2z";
+      name = "kactivitymanagerd-5.6.4.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kde-cli-tools-5.6.3.tar.xz";
-      sha256 = "1cxbvgc3nhrr98ygm3i7srr26ds2rmbg6fzjqvdz2z4bz80ai892";
-      name = "kde-cli-tools-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kde-cli-tools-5.6.4.tar.xz";
+      sha256 = "1kmhi9jx40s8i8zvim0v9dx66gpg6nvjl88ir0w7r903c4c58kpm";
+      name = "kde-cli-tools-5.6.4.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kdecoration-5.6.3.tar.xz";
-      sha256 = "03iryqrkrpphvc8xpqmmpbdgg7rim9yvvyx3kxrjgpbh2xy6rwsr";
-      name = "kdecoration-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kdecoration-5.6.4.tar.xz";
+      sha256 = "0i84nii940xnd94cch4z7zax3y157mjfngcil34ar0n2lpgya2ap";
+      name = "kdecoration-5.6.4.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kde-gtk-config-5.6.3.tar.xz";
-      sha256 = "0jiraahajpfn5k81j077l4ipfadq9aqnnca0kfyag488mhkgmil1";
-      name = "kde-gtk-config-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kde-gtk-config-5.6.4.tar.xz";
+      sha256 = "11798j2024zjpjmpiwj8a9kp3r9lpkahpvkpyxq2pqsvj4rfi55r";
+      name = "kde-gtk-config-5.6.4.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kdeplasma-addons-5.6.3.tar.xz";
-      sha256 = "1p70ms91hd9lhg9fabnrpz1wkc2la9315ffk2wxi334sx4k70gcs";
-      name = "kdeplasma-addons-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kdeplasma-addons-5.6.4.tar.xz";
+      sha256 = "0h20nq5kkd8gn4x2fysfmzwina6cb98d41c8m7c2vxiw6ycsl5id";
+      name = "kdeplasma-addons-5.6.4.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kgamma5-5.6.3.tar.xz";
-      sha256 = "1wv32s6yc4b8qaskdb444r7j918pz0x8mkal5affbr12vzfz8m6r";
-      name = "kgamma5-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kgamma5-5.6.4.tar.xz";
+      sha256 = "0zc7rdw52awrasiynd3b6lhizpzh8yj097fplvnni7nq6mxsc3x3";
+      name = "kgamma5-5.6.4.tar.xz";
     };
   };
   khelpcenter = {
-    version = "5.6.3";
+    version = "5.6.4.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/khelpcenter-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/khelpcenter-5.6.4.1.tar.xz";
       sha256 = "14mwy1rv04mp92dfci6ak6dvmaqx2vc0yk0zyp1v6s64jiry658g";
-      name = "khelpcenter-5.6.3.tar.xz";
+      name = "khelpcenter-5.6.4.1.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/khotkeys-5.6.3.tar.xz";
-      sha256 = "05235ckdr81cl46iyalapjxxmybqd8b2zy1yqclv7fwld2c347pc";
-      name = "khotkeys-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/khotkeys-5.6.4.tar.xz";
+      sha256 = "1xkxzganifvcrinj2hwp9927yqzsqp0mawnfbxnpyhas2jj813c5";
+      name = "khotkeys-5.6.4.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kinfocenter-5.6.3.tar.xz";
-      sha256 = "1rvixj9sr98abna8ss6bmvf7g7i4nm5xa49dv4d42874kskqjci5";
-      name = "kinfocenter-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kinfocenter-5.6.4.tar.xz";
+      sha256 = "19rkb2rprfyh9i4dn7kz2gf4yxmigq3qdhksffn56g2r77wfp56c";
+      name = "kinfocenter-5.6.4.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kmenuedit-5.6.3.tar.xz";
-      sha256 = "169ybp4vvay5isfwk2kv73npspiww2abb4vaa7af8rbiv82cwr0g";
-      name = "kmenuedit-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kmenuedit-5.6.4.tar.xz";
+      sha256 = "1si5gxlcvdywbzwgw6xnwkx509gbc9jpbw5n1kgzxrya0s0baf0z";
+      name = "kmenuedit-5.6.4.tar.xz";
     };
   };
   kscreen = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kscreen-5.6.3.tar.xz";
-      sha256 = "1cvgxwdh742r7dk59qqa4w28sd7k62gjy7w5hmq3dnhka0nlxr74";
-      name = "kscreen-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kscreen-5.6.4.tar.xz";
+      sha256 = "0h722khwnd41537daz5v1303jz7h2b72x9gdfxbihvb7gxaxq9yj";
+      name = "kscreen-5.6.4.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kscreenlocker-5.6.3.tar.xz";
-      sha256 = "13fqmazqrhcdg32iwdym9rci9fj2jn02mkc01rz8fw9a8fwxzdcn";
-      name = "kscreenlocker-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kscreenlocker-5.6.4.tar.xz";
+      sha256 = "0anhcpl5r0x17i412imn8q0078dqpxgn1wmjz8xjfn33i2y32k0h";
+      name = "kscreenlocker-5.6.4.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/ksshaskpass-5.6.3.tar.xz";
-      sha256 = "0bxpwlylfnicipwkf5fq3s62w9gq8gcxl6iby1lmw8m55fm1xd7y";
-      name = "ksshaskpass-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/ksshaskpass-5.6.4.tar.xz";
+      sha256 = "1qzxj152pq53ach0ddc7adg6dvz250pzd5vaz7w79jbjn9pgkaky";
+      name = "ksshaskpass-5.6.4.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/ksysguard-5.6.3.tar.xz";
-      sha256 = "0vh0wpsv0jlj6lq6fl45k7aivbj2nwq5ksfnyad74v20qhy2069b";
-      name = "ksysguard-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/ksysguard-5.6.4.tar.xz";
+      sha256 = "0003w4kad8lvs0hi49qq49sxg8hsqa1b82miw0cmb3r08ivr1pc1";
+      name = "ksysguard-5.6.4.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kwallet-pam-5.6.3.tar.xz";
-      sha256 = "1zy5s3pv7qlyckzaz7yvqzb0w478q6zldmm5w7m4ax90j16ihg7n";
-      name = "kwallet-pam-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kwallet-pam-5.6.4.tar.xz";
+      sha256 = "1yr5nhxrrkz49qn1nd7ql6k1wvilzy1vg40m3x65wk3gbgajq2xj";
+      name = "kwallet-pam-5.6.4.tar.xz";
     };
   };
   kwayland = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kwayland-5.6.3.tar.xz";
-      sha256 = "04rpvgs25dqrac8bg46w1dpxpwavrlrjyc71bxqiddrya798485v";
-      name = "kwayland-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kwayland-5.6.4.tar.xz";
+      sha256 = "0limprv5sniscnar6l0q2805nvfiv375r4kdwwlq8r0g7cj1bb6q";
+      name = "kwayland-5.6.4.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kwayland-integration-5.6.3.tar.xz";
-      sha256 = "19p224n7knih7gikcxkx6n4v49ysgkxd6ghpqwnw5y6jx147qyg4";
-      name = "kwayland-integration-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kwayland-integration-5.6.4.tar.xz";
+      sha256 = "1jxl6pmbq33sv09lrs558hpy7n7liz3c0l9mmnsnvam43lmj2mzi";
+      name = "kwayland-integration-5.6.4.tar.xz";
     };
   };
   kwin = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kwin-5.6.3.tar.xz";
-      sha256 = "0dxscqk5kqkqfq5cs8qpfwi38i20q3w7r8wvq5l8r9q0q56bsnrk";
-      name = "kwin-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kwin-5.6.4.tar.xz";
+      sha256 = "09869hnck8fas5hkpnn7przdn2hzj8cljpasnzy30nc3h5823rdc";
+      name = "kwin-5.6.4.tar.xz";
     };
   };
   kwrited = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/kwrited-5.6.3.tar.xz";
-      sha256 = "18lqr7an6zzlqs2s50arw5zwfdzxl644c7i00j332nlv23yxc1g3";
-      name = "kwrited-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/kwrited-5.6.4.tar.xz";
+      sha256 = "0cgi9ad0kns5z926hbdpg1hrp3pcpjcfpxna248qq7xf9il8cg2q";
+      name = "kwrited-5.6.4.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/libkscreen-5.6.3.tar.xz";
-      sha256 = "0w1v432i8xjk0xgs6vbz68myfqfa93kzhhya4mqri7jzjc6nyc1y";
-      name = "libkscreen-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/libkscreen-5.6.4.tar.xz";
+      sha256 = "1rrargaaz39xxn9rgvlgm15c9y4zyvz35h4dv6fz7vrix2cjpqkx";
+      name = "libkscreen-5.6.4.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/libksysguard-5.6.3.tar.xz";
-      sha256 = "16pf9p9dbq08mlqrcqrxsmwxgi1dp1rzbm4icksr99cjm30zss0g";
-      name = "libksysguard-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/libksysguard-5.6.4.tar.xz";
+      sha256 = "0acwb9qnrygggywyf5vj7768mp269hmnxz2q0vgn3pwpc68l4xj6";
+      name = "libksysguard-5.6.4.tar.xz";
     };
   };
   milou = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/milou-5.6.3.tar.xz";
-      sha256 = "18d3knb1ndj39pffy5xsqdyncsym0izv73r0cmmc3mw8x7xshcfc";
-      name = "milou-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/milou-5.6.4.tar.xz";
+      sha256 = "1j22i98qwc14xbhc2yy0qq100rnddkmkr6q432pfd2cz31l5pvyk";
+      name = "milou-5.6.4.tar.xz";
     };
   };
   oxygen = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/oxygen-5.6.3.tar.xz";
-      sha256 = "1pnal63by1hnjal356lmadk7sxq2pndi1gfhf8lmqpw0n5dwd9ng";
-      name = "oxygen-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/oxygen-5.6.4.tar.xz";
+      sha256 = "0h8ib1b7l1i92vnwhzdxsw8vspx420dk1pw3dg0p550vw411nfm9";
+      name = "oxygen-5.6.4.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-desktop-5.6.3.tar.xz";
-      sha256 = "0dk4ya5srb4czslakbi1f7gyrriv1lb6cdkfirqznax561bk6dk7";
-      name = "plasma-desktop-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-desktop-5.6.4.tar.xz";
+      sha256 = "0xj8y2w8qzxih47qmyg31h588i8g2nlyx7rr3qkj8zvllq1fqspw";
+      name = "plasma-desktop-5.6.4.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-integration-5.6.3.tar.xz";
-      sha256 = "0wx62s6l8kqhsrc88zji9ydaqgplc9y7l2s52qfwm2g464k4i1qw";
-      name = "plasma-integration-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-integration-5.6.4.tar.xz";
+      sha256 = "1aqv3agcba6w789mmg0r56afywqkxwcwnvfznaxzzwi33y039x4m";
+      name = "plasma-integration-5.6.4.tar.xz";
     };
   };
   plasma-mediacenter = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-mediacenter-5.6.3.tar.xz";
-      sha256 = "17g5hkpjqsifb413f4p9y10hnbk74k3vbk5srcx46byrsjbkasgq";
-      name = "plasma-mediacenter-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-mediacenter-5.6.4.tar.xz";
+      sha256 = "0w2s6s4azdh3if2w88p5h2p8kw14l7z6h6pddj3m4hyq2nyk5izc";
+      name = "plasma-mediacenter-5.6.4.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-nm-5.6.3.tar.xz";
-      sha256 = "0axsv7nxfwqhjq3j5yn30b76wvr8p21p5jlqspq7yxhmxhk88x4j";
-      name = "plasma-nm-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-nm-5.6.4.tar.xz";
+      sha256 = "1g0flz5f8ydbi1an55anw4zz1h2wmf6xq500qs7ww038gk24113v";
+      name = "plasma-nm-5.6.4.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-pa-5.6.3.tar.xz";
-      sha256 = "1d623xav0ckabckr9v51sg6a6695fi7pkcy86q2lrpg1m6f2m2l3";
-      name = "plasma-pa-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-pa-5.6.4.tar.xz";
+      sha256 = "0whlqhlnadk20qjmiyhxxsh0g1djmn6hjiqlpya224gjdpg9205s";
+      name = "plasma-pa-5.6.4.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-sdk-5.6.3.tar.xz";
-      sha256 = "0w8gcm0hgqk3yqr981zf1xzd024b06y7zxqmzsbzcr3sfh85f0b2";
-      name = "plasma-sdk-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-sdk-5.6.4.tar.xz";
+      sha256 = "1x2g1kf40g249n7hcq15k4nxv269lw2v4y49j448gzp4hglfkq4i";
+      name = "plasma-sdk-5.6.4.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-workspace-5.6.3.tar.xz";
-      sha256 = "0p4g15x1ifcc4kn224h66a6fyv3iki1qqpfnihvmkdxmifmbzy2c";
-      name = "plasma-workspace-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-workspace-5.6.4.tar.xz";
+      sha256 = "1rrhw13hr8b3088lxjzaks439yi1kx53qxm8iwspnnkx9b88n18v";
+      name = "plasma-workspace-5.6.4.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/plasma-workspace-wallpapers-5.6.3.tar.xz";
-      sha256 = "0jdwm01q7h47qrx832kqshrh17dz4dhjbqmy1x17barxd759kd09";
-      name = "plasma-workspace-wallpapers-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/plasma-workspace-wallpapers-5.6.4.tar.xz";
+      sha256 = "1nzzi19jgfprlhiq7kfarv1z4c4p2vcdds75hk304sb2bj0a1fq3";
+      name = "plasma-workspace-wallpapers-5.6.4.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.6.3";
+    version = "1-5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/polkit-kde-agent-1-5.6.3.tar.xz";
-      sha256 = "1d28v8fb5w5snfn5nwghz8mwvk8p1ahs3kxjkhqkwb6sb6l0kkq1";
-      name = "polkit-kde-agent-1-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/polkit-kde-agent-1-5.6.4.tar.xz";
+      sha256 = "07lkhsb9yr4223qxlfkzl54jsl3amdlf9f86cqh1mryk9hqx4p6z";
+      name = "polkit-kde-agent-1-5.6.4.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/powerdevil-5.6.3.tar.xz";
-      sha256 = "1gq04f2pgr3y7wi3jg6xrk8b3fhf1fqn82knv7cix0d5b2khy2lp";
-      name = "powerdevil-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/powerdevil-5.6.4.tar.xz";
+      sha256 = "0yv0wcfs678z1h0lglsky439c8qqiz0m6630sv254xydsdwld1m5";
+      name = "powerdevil-5.6.4.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/sddm-kcm-5.6.3.tar.xz";
-      sha256 = "1kqkl4p65vl2mvgigw24w3p9p4f0j2fz4d2rv1iy2w93kznl9b4s";
-      name = "sddm-kcm-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/sddm-kcm-5.6.4.tar.xz";
+      sha256 = "05f7xx0ayyq5l15j7cq6rpb9l473lkizcf41yrr0aszrzj45i94v";
+      name = "sddm-kcm-5.6.4.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/systemsettings-5.6.3.tar.xz";
-      sha256 = "16fgr1qwfbmzriajisq4sj978lni11d4ig80z7k1h7g5xxhahk9k";
-      name = "systemsettings-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/systemsettings-5.6.4.tar.xz";
+      sha256 = "1i4pqz4whikcvnpprkv9hd435h4akrnmqrjcvq55v3nr8fxd0dlv";
+      name = "systemsettings-5.6.4.tar.xz";
     };
   };
   user-manager = {
-    version = "5.6.3";
+    version = "5.6.4";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.6.3/user-manager-5.6.3.tar.xz";
-      sha256 = "1slvz0nxhafpprbdzf87dpiw62yar62ia78rcr9xabgz2rfl0bhl";
-      name = "user-manager-5.6.3.tar.xz";
+      url = "${mirror}/stable/plasma/5.6.4/user-manager-5.6.4.tar.xz";
+      sha256 = "1p1xxs4hjacdn2kr2v2rx1c7kipkgsf8wp3bvpf9vpg4g384p2rm";
+      name = "user-manager-5.6.4.tar.xz";
     };
   };
 }
