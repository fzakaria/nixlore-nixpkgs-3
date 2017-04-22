From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gogs: improve cookieSecure documentation
Date: Sat, 22 Apr 2017 16:16:37 +0000
Message-ID: <25116.patch.036e0f114a83@nixpkgs.nixlore.dev>
In-Reply-To: <25116@nixpkgs.nixlore.dev>
References: <25116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25116/commits/036e0f114a83da8b90c620677d14fc8d0e05f64d
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gogs.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index d42367761ab2..ad2e36d04d53 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -170,9 +170,8 @@ in
         type = types.bool;
         default = false;
         description = ''
-          Marks session cookies as "secure," which means browsers may
-          ensure that the cookie is only sent under an HTTPS connection.
-          It's good to enable this if Gogs is being served over HTTPS.
+          Marks session cookies as "secure" as a hint for browsers to only send
+          them via HTTPS. This option is recommend, if Gogs is being served over HTTPS.
         '';
       };
 
