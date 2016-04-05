From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/60] nixos/taskserver/helper: Fix docstring of add_user
Date: Tue, 05 Apr 2016 17:20:58 +0000
Message-ID: <14476.patch.394e64e4fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/394e64e4fbc7ff4f77fd241d5811acf2bdd5a998
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have already revamped the CLI subcommands in commit
e2383b84f88e0e7d35f6a3a846b54c69e3bee6ee.

This was just an artifact that was left because of this.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/helper-tool.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/taskserver/helper-tool.py b/nixos/modules/services/misc/taskserver/helper-tool.py
index f5d3c2ecbd37..03e7cdf8987a 100644
--- a/nixos/modules/services/misc/taskserver/helper-tool.py
+++ b/nixos/modules/services/misc/taskserver/helper-tool.py
@@ -570,7 +570,7 @@ def add_user(organisation, user):
     and print the key of the new user.
 
     The client certificate along with it's public key can be shown via the
-    'export-user' subcommand.
+    'user export' subcommand.
     """
     userobj = organisation.add_user(user)
     if userobj is None:
