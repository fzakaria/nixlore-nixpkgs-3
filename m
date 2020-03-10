From: "Masayuki Takeda" <mtakeda.enigsol@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] brainworkshop: fix datadir creation
Date: Tue, 10 Mar 2020 07:16:36 +0000
Message-ID: <82220.patch.a7f16fa56e94@nixpkgs.nixlore.dev>
In-Reply-To: <82220@nixpkgs.nixlore.dev>
References: <82220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82220/commits/a7f16fa56e944d61ba30578cd50b8d3c380e4d0c
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/brainworkshop/datadir.patch | 16 ++++++++++++++++
 pkgs/games/brainworkshop/default.nix   |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/games/brainworkshop/datadir.patch

diff --git a/pkgs/games/brainworkshop/datadir.patch b/pkgs/games/brainworkshop/datadir.patch
new file mode 100644
index 000000000000..37db930098e9
--- /dev/null
+++ b/pkgs/games/brainworkshop/datadir.patch
@@ -0,0 +1,16 @@
+diff --git a/brainworkshop.pyw b/brainworkshop.pyw
+index 1da53fd..42af693 100644
+--- a/brainworkshop.pyw
++++ b/brainworkshop.pyw
+@@ -686,8 +686,9 @@ class Message:
+ def check_and_move_user_data():
+     if not '--datadir' in sys.argv and \
+       (not os.path.exists(get_data_dir()) or len(os.listdir(get_data_dir())) < 1):
+-        import shutil
+-        shutil.copytree(get_old_data_dir(), get_data_dir())
++        import subprocess
++        subprocess.run(["mkdir", "-p", get_data_dir()], check=True)
++        subprocess.run(["cp", "--no-preserve=mode,ownership", "-r", get_old_data_dir(), get_data_dir()], check=True)
+         if len(os.listdir(get_old_data_dir())) > 2:
+             Message(
+ """Starting with version 4.8.2, Brain Workshop stores its user profiles \
diff --git a/pkgs/games/brainworkshop/default.nix b/pkgs/games/brainworkshop/default.nix
index 028617b498e5..2992409e61ad 100644
--- a/pkgs/games/brainworkshop/default.nix
+++ b/pkgs/games/brainworkshop/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
+  patches = [ ./datadir.patch ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp -r ./* $out/bin/
