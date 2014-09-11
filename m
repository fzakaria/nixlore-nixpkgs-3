From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] IntelliJ IDEA: do not assume that we are using OpenJDK.
Date: Thu, 11 Sep 2014 17:52:30 +0000
Message-ID: <4036.patch.f3e0f5e75559@nixpkgs.nixlore.dev>
In-Reply-To: <4036@nixpkgs.nixlore.dev>
References: <4036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4036/commits/f3e0f5e75559791066223997edfe45d76adf4bee
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index caa9523af6f6..c673ea672c7c 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -42,7 +42,9 @@ let
 
       mkdir -p $out/bin
 
-      jdk=${jdk}/lib/openjdk
+      [ -d ${jdk}/lib/openjdk ] \
+        && jdk=${jdk}/lib/openjdk \
+        || jdk=${jdk}
 
       makeWrapper $out/idea-$build/bin/idea.sh $out/bin/idea \
         --prefix PATH : ${jdk}/bin:${coreutils}/bin:${gnugrep}/bin:${which}/bin:${git}/bin \
