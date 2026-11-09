From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nori: support v-prefixed release tags in updater
Date: Mon, 09 Nov 2026 19:16:59 +0000
Message-ID: <585652.patch.11585ef68290@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/11585ef682906c038e3373bea7b5827e71115800
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191659._cwamilBe9kKRawHeaD08ie-ILcftC4Y-pDVQHKBuhU@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 73ad03a34a9b..9398f46c3336 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -70,7 +70,9 @@ buildFHSEnv (
       export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
     '';
 
-    passthru.updateScript = nix-update-script { };
+    passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v([\\d.]+)" ];
+  };
 
     meta = {
       maintainers = with lib.maintainers; [ juanqp07 ];
