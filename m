From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Infinoted service: cleanup redundant shebang
Date: Thu, 24 Nov 2016 15:17:07 +0000
Message-ID: <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/b4742876c00cebd9ed2d1167d9e09fad9ad467d3
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index b55859dfaa04..963147b18a04 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -135,7 +135,6 @@ in {
           PermissionsStartOnly = true;
         };
         preStart = ''
-          #!${pkgs.stdenv.shell}
           mkdir -p /var/lib/infinoted
           install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
           cat >>/var/lib/infinoted/infinoted.conf <<EOF
