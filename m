From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/fail2ban: add Deric-W to maintainers
Date: Tue, 22 Sep 2026 08:07:19 +0000
Message-ID: <565770.patch.deed0c426c79@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/deed0c426c79de79565819fe09ac63205627e390
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fail2ban.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index d10a00420513..ad16269c52e8 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -2,6 +2,8 @@
 {
   name = "fail2ban";
 
+  meta.maintainers = pkgs.fail2ban.meta.maintainers;
+
   nodes.machine = { ... }: {
     services.fail2ban = {
       enable = true;
