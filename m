From: "Zetok Zalbavar" <zetok@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd: correct docs about bandwidth setting
Date: Tue, 30 May 2017 21:12:33 +0000
Message-ID: <26261.patch.40db74e00012@nixpkgs.nixlore.dev>
In-Reply-To: <26261@nixpkgs.nixlore.dev>
References: <26261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26261/commits/40db74e00012a883aaf5cb64b5164524c9fc6984
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 4e176353fc28..7622f030f832 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -212,7 +212,8 @@ in
         type = with types; nullOr int;
         default = null;
         description = ''
-           Set a router bandwidth limit integer in kbps or letters: L (32), O (256), P (2048), X (>9000)
+           Set a router bandwidth limit integer in KBps.
+           If not set, i2pd defaults to 32KBps.
         '';
       };
 
