From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtfutil: init at 0.19.1
Date: Thu, 15 Aug 2019 21:48:13 +0000
Message-ID: <66695.patch.3e406d8fb963@nixpkgs.nixlore.dev>
In-Reply-To: <66695@nixpkgs.nixlore.dev>
References: <66695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66695/commits/3e406d8fb9637ca9a01630f79986c9a502866b8d
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wtfutil/default.nix | 33 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/wtfutil/default.nix

diff --git a/pkgs/tools/misc/wtfutil/default.nix b/pkgs/tools/misc/wtfutil/default.nix
new file mode 100644
index 000000000000..5846ffe0a458
--- /dev/null
+++ b/pkgs/tools/misc/wtfutil/default.nix
@@ -0,0 +1,33 @@
+{ buildGoModule, fetchFromGitHub, stdenv } :
+
+buildGoModule rec {
+  pname = "wtfutil";
+  version = "0.19.1";
+
+  src = fetchFromGitHub {
+    owner = "wtfutil";
+    repo = "wtf";
+    rev = "v${version}";
+    sha256 = "19qzg5blqm5p7rrnaqh4f9aj53i743mawjnd1h9lfahbgmil1d24";
+  };
+
+  modSha256 = "1q21pc4yyiq4dihsb9n7261ssj52nnik8dq6fg4gvlnnpgcjp570";
+
+  # As per https://github.com/wtfutil/wtf/issues/501, one of the
+  # dependencies can't be fetched, so vendored dependencies should
+  # be used instead
+  modBuildPhase = ''
+    runHook preBuild
+    make build -mod=vendor
+    runHook postBuild
+  '';
+
+  meta = with stdenv.lib; {
+    description = "The personal information dashboard for your terminal.";
+    homepage = https://wtfutil.com;
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ yrashk ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24253c9225d3..ef5f8ba041fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24401,6 +24401,8 @@ in
 
   wraith = callPackage ../applications/networking/irc/wraith { };
 
+  wtfutil = callPackage ../tools/misc/wtfutil { };
+
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
   wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
