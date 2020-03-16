From: "Ente" <ducksource@duckpond.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Atomic write_file
Date: Mon, 16 Mar 2020 22:02:31 +0000
Message-ID: <82755.patch.d304353abe21@nixpkgs.nixlore.dev>
In-Reply-To: <82755@nixpkgs.nixlore.dev>
References: <82755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82755/commits/d304353abe21350e545bfa648288d28743bbeb71
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 15e448b787aa..68660df06f99 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -16,7 +16,7 @@ my $gidMap = -e $gidMapFile ? decode_json(read_file($gidMapFile)) : {};
 
 sub updateFile {
     my ($path, $contents, $perms) = @_;
-    write_file("$path.tmp", { binmode => ':utf8', perms => $perms // 0644 }, $contents);
+    write_file("$path.tmp", { binmode => ':utf8', perms => $perms // 0644, atomic => 1 }, $contents);
     rename("$path.tmp", $path) or die;
 }
 
