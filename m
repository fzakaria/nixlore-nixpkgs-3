From: "Viktor Kleen" <viktor@kleen.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: support PowerPC
Date: Sun, 20 Jan 2019 02:02:50 +0000
Message-ID: <54350.patch.469ecc709854@nixpkgs.nixlore.dev>
In-Reply-To: <54350@nixpkgs.nixlore.dev>
References: <54350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54350/commits/469ecc709854bb1fd8ff2a68dbc429647ff66f88
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common.nix b/pkgs/development/compilers/llvm/common.nix
index 27f48ff3f113..df0cd29ad5b7 100644
--- a/pkgs/development/compilers/llvm/common.nix
+++ b/pkgs/development/compilers/llvm/common.nix
@@ -12,6 +12,8 @@ rec {
       "ARM"
     else if platform.parsed.cpu.family == "mips" then
       "Mips"
+    else if platform.parsed.cpu.family == "power" then
+      "PowerPC"
     else
       throw "Unsupported system";
 
