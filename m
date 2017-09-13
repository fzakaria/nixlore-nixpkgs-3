From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking.defaultMailServer.authPassFile: allow types.path
Date: Wed, 13 Sep 2017 06:16:28 +0000
Message-ID: <29298.patch.da15b5f056e1@nixpkgs.nixlore.dev>
In-Reply-To: <29298@nixpkgs.nixlore.dev>
References: <29298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29298/commits/da15b5f056e1aab36f6bc318d6aa19959065ab38
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssmtp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
index 44756171b74c..94b19219e078 100644
--- a/nixos/modules/programs/ssmtp.nix
+++ b/nixos/modules/programs/ssmtp.nix
@@ -103,9 +103,9 @@ in
       };
 
       authPassFile = mkOption {
-        type = types.nullOr types.str;
+        type = types.nullOr (types.either types.str types.path);
         default = null;
-        example = "/run/keys/ssmtp-authpass";
+        example = /home/user/locally-stored-pass-file;
         description = ''
           Path to a file that contains the password used for SMTP auth. The file
           should not contain a trailing newline, if the password does not contain one.
