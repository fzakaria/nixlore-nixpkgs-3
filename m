From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/languiagetool: avoid systemd-confinement
Date: Thu, 02 Apr 2020 15:15:01 +0000
Message-ID: <84115.patch.c3d1b9fa006a@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/c3d1b9fa006a58f3409b7c6792653d8b02b42efa
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/languagetool.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index 343a3394086f..f27d2dd4a872 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -63,13 +63,6 @@ in
         PrivateNetwork = !cfg.public;
         RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
       };
-      confinement = {
-        enable = true;
-        # besides the config argument, the config file can refer to other
-        # files in some keys, including arbitrary spellcheck dicrtionaries
-        # with the lang-xx-dictPath (eg: lang-tr-dictPath=/path/to/tr.dic)
-        fullUnit = true;
-      };
     };
     users.users.langtool = {
       isSystemUser = true;
