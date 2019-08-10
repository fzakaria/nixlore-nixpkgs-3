From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-better-npm-completion: init at 2017-07-02
Date: Sat, 10 Aug 2019 09:40:54 +0000
Message-ID: <66428.patch.92cf96cb6aa5@nixpkgs.nixlore.dev>
In-Reply-To: <66428@nixpkgs.nixlore.dev>
References: <66428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66428/commits/92cf96cb6aa545ea68e72ae19461aef7050f86fb
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zsh/zsh-better-npm-completion/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/shells/zsh/zsh-better-npm-completion/default.nix

diff --git a/pkgs/shells/zsh/zsh-better-npm-completion/default.nix b/pkgs/shells/zsh/zsh-better-npm-completion/default.nix
new file mode 100644
index 000000000000..77d09088827c
--- /dev/null
+++ b/pkgs/shells/zsh/zsh-better-npm-completion/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "zsh-better-npm-completion";
+  version = "unstable-2017-07-02";
+
+  src = fetchFromGitHub {
+    owner = "lukechilds";
+    repo = pname;
+    rev = "b61f6bb4e640728c42ae84ca55a575ee88c60fe8";
+    sha256 = "00c1gdsam0z6v09fvz7hyl0zgmgnwbf59i1yrbkrz08frjlr16ax";
+  };
+
+  installPhase = ''
+    install -D -m 0444 zsh-better-npm-completion.plugin.zsh \
+      $out/share/zsh/plugins/zsh-better-npm-completion/zsh-better-npm-completion.plugin.zsh
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Better completion for npm";
+    homepage = https://github.com/lukechilds/zsh-better-npm-completion;
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c7873b23be4..cb87ce08d711 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7106,6 +7106,8 @@ in
 
   zsh-autoenv = callPackage ../tools/misc/zsh-autoenv { };
 
+  zsh-better-npm-completion = callPackage ../shells/zsh/zsh-better-npm-completion { };
+
   zsh-git-prompt = callPackage ../shells/zsh/zsh-git-prompt { };
 
   zsh-history-substring-search = callPackage ../shells/zsh/zsh-history-substring-search { };
