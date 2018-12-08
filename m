From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] gawk-with-extensions.nix: lib is not used
Date: Sat, 08 Dec 2018 09:27:50 +0000
Message-ID: <51721.patch.23e14da330e0@nixpkgs.nixlore.dev>
In-Reply-To: <51721@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721/commits/23e14da330e09face69f289a49f8363615af9297
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawk-with-extensions.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
index 027ae0790aa8..751e5181bb58 100644
--- a/pkgs/tools/text/gawk/gawk-with-extensions.nix
+++ b/pkgs/tools/text/gawk/gawk-with-extensions.nix
@@ -1,4 +1,4 @@
-{ runCommand, gawk, lib, extensions, makeWrapper }:
+{ runCommand, gawk, extensions, makeWrapper }:
 
 runCommand "gawk-with-extensions" {
   buildInputs = [ makeWrapper gawk ] ++ extensions;
