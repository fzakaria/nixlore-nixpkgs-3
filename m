From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] powerd: init at 1.0.0
Date: Sun, 15 Dec 2019 19:23:37 +0000
Message-ID: <75706.patch.024240a06694@nixpkgs.nixlore.dev>
In-Reply-To: <75706@nixpkgs.nixlore.dev>
References: <75706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75706/commits/024240a066943d78700e5836f0cf93a3f9ef4dfe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/powerd/default.nix | 30 +++++++++
 pkgs/os-specific/linux/powerd/deps.nix    | 75 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/os-specific/linux/powerd/default.nix
 create mode 100644 pkgs/os-specific/linux/powerd/deps.nix

diff --git a/pkgs/os-specific/linux/powerd/default.nix b/pkgs/os-specific/linux/powerd/default.nix
new file mode 100644
index 000000000000..37221713d94c
--- /dev/null
+++ b/pkgs/os-specific/linux/powerd/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildGoPackage, fetchFromGitHub, makeWrapper, libnotify }:
+
+buildGoPackage rec {
+  pname = "powerd";
+  version = "1.0.0";
+
+  goPackagePath = "github.com/shizonic/powerd";
+  goDeps = ./deps.nix;
+
+  src = fetchFromGitHub {
+    owner = "shizonic";
+    repo = "powerd";
+    rev = version;
+    sha256 = "194jjir1clzf6av65f12fi6a2h2g4zz54jbq2hg7hnlzxsd36mjp";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $bin/bin/powerd --prefix PATH : ${libnotify}/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Simple daemon to handle battery power levels";
+    homepage = src.meta.homepage;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/os-specific/linux/powerd/deps.nix b/pkgs/os-specific/linux/powerd/deps.nix
new file mode 100644
index 000000000000..a47d83576143
--- /dev/null
+++ b/pkgs/os-specific/linux/powerd/deps.nix
@@ -0,0 +1,75 @@
+# file generated from Gopkg.lock using dep2nix (https://github.com/nixcloud/dep2nix)
+[
+  {
+    goPackagePath  = "github.com/gen2brain/beeep";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gen2brain/beeep";
+      rev =  "4e430518395f1fa4d699f30e8d9420218dd311cd";
+      sha256 = "0mbn5y1wggwv0l2fh5hxh98mzixd9ix355h6hvi2f61kp148lb95";
+    };
+  }
+  {
+    goPackagePath  = "github.com/godbus/dbus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/godbus/dbus";
+      rev =  "66d97aec3384421e393c2a76b770a1b5c31d07a8";
+      sha256 = "069zizad7bd102aszxm3ryc1p8vnv0dh974y54ssympga8fbarqh";
+    };
+  }
+  {
+    goPackagePath  = "github.com/gopherjs/gopherjs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gopherjs/gopherjs";
+      rev =  "d547d1d9531ed93dbdebcbff7f83e7c876a1e0ee";
+      sha256 = "0rhgxfh8b3qq4imkw6dmv0hxsmflm9pkax8i7a9z8q464z1ixrz7";
+    };
+  }
+  {
+    goPackagePath  = "github.com/gopherjs/gopherwasm";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gopherjs/gopherwasm";
+      rev =  "b0e1786f520333e4546f02930c5ca8a929b38841";
+      sha256 = "1ldv294h5ajn27i05861q43rzrjc27v2r35m0ybz259rki5xh7xj";
+    };
+  }
+  {
+    goPackagePath  = "github.com/nu7hatch/gouuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/nu7hatch/gouuid";
+      rev =  "179d4d0c4d8d407a32af483c2354df1d2c91e6c3";
+      sha256 = "1isyfix5w1wm26y3a15ha3nnpsxqaxz5ngq06hnh6c6y0inl2fwj";
+    };
+  }
+  {
+    goPackagePath  = "github.com/urfave/cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/urfave/cli";
+      rev =  "cfb38830724cc34fedffe9a2a29fb54fa9169cd1";
+      sha256 = "0y6f4sbzkiiwrxbl15biivj8c7qwxnvm3zl2dd3mw4wzg4x10ygj";
+    };
+  }
+  {
+    goPackagePath  = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev =  "93218def8b18e66adbdab3eca8ec334700329f1f";
+      sha256 = "0v0zdnsi0vw03dcfir7b228g02ag7jr7mgbgv6lnjwbbccxv07pz";
+    };
+  }
+  {
+    goPackagePath  = "gopkg.in/toast.v1";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-toast/toast";
+      rev =  "0a84660828b24d25b35525c9a1f1f51267f8da91";
+      sha256 = "08jr97arj0pzkdf4xwd6iww9w5dgwfjzwkgvkzv9j7f0czx55vxn";
+    };
+  }
+]
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bfa97e1f31..733f091d390d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5764,6 +5764,8 @@ in
 
   povray = callPackage ../tools/graphics/povray { };
 
+  powerd = callPackage ../os-specific/linux/powerd { };
+
   ppl = callPackage ../development/libraries/ppl { };
 
   pplatex = callPackage ../tools/typesetting/tex/pplatex { };
