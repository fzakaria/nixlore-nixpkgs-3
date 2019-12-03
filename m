From: "mtetreault" <mathieu.alexandre.tetreault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-powerlevel9k: 2017-11-10 -> v0.6.7
Date: Tue, 03 Dec 2019 03:31:44 +0000
Message-ID: <74889.patch.dd662bd146f4@nixpkgs.nixlore.dev>
In-Reply-To: <74889@nixpkgs.nixlore.dev>
References: <74889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74889/commits/dd662bd146f42378e74750e22f3e3fd1a6a1ac51
X-GitHub-Login: mtetreault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-powerlevel9k/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-powerlevel9k/default.nix b/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
index c80ff0da60af..e259bacd8763 100644
--- a/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
+++ b/pkgs/shells/zsh/zsh-powerlevel9k/default.nix
@@ -3,14 +3,14 @@
 # To make use of this derivation, use
 # `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel9k}/share/zsh-powerlevel9k/powerlevel9k.zsh-theme";`
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec{
   pname = "powerlevel9k";
-  version = "2017-11-10";
+  version = "0.6.7";
   src = fetchFromGitHub {
-    owner = "bhilburn";
+    owner = "Powerlevel9k";
     repo = "powerlevel9k";
-    rev = "87acc51acab3ed4fd33cda2386abed6f98c80720";
-    sha256 = "0v1dqg9hvycdkcvklg2njff97xwr8rah0nyldv4xm39r77f4yfvq";
+    rev = "v${version}";
+    sha256 = "1pyg3dzr715bcm7yqanfh682yclvnb0hm6ld1x3jqx2hddqzs2js";
   };
 
   installPhase= ''
