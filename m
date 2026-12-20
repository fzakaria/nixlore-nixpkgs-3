From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unixtools.locale: use openbsd.locale on OpenBSD
Date: Sun, 20 Dec 2026 17:42:33 +0000
Message-ID: <605140.patch.92ecc105e63d@nixpkgs.nixlore.dev>
In-Reply-To: <605140@nixpkgs.nixlore.dev>
References: <605140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605140/commits/92ecc105e63d8cdea58aa3a6f0f937580a9eba73
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/top-level/unixtools.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index bf37bbf047e6..c38367c24550 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -154,6 +154,7 @@ let
       linux = pkgs.glibc;
       darwin = pkgs.darwin.adv_cmds;
       freebsd = pkgs.freebsd.locale;
+      openbsd = pkgs.openbsd.locale;
       # technically just targeting glibc version
       # no obvious exec in manpage
       binlore = ''
