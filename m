From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/60] nixos/taskserver: Fix wrong option doc references
Date: Tue, 05 Apr 2016 17:20:57 +0000
Message-ID: <14476.patch.e06dd999f785@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/e06dd999f7858c7a924cec552bcd5ac90193e00d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options client.allow and client.deny are gone since the commit
8b793d1916387c67f8eeb137789b1b41a1f94537, so let's fix that.

No feature changes, only fixes the descriptions of allowedClientIDs and
disallowedClientIDs.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 4d3afdeedfa7..0b86b42f2cc7 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -303,7 +303,7 @@ in {
 
           The values <literal>all</literal> or <literal>none</literal> have
           special meaning. Overidden by any entry in the option
-          <option>services.taskserver.client.deny</option>.
+          <option>services.taskserver.disallowedClientIDs</option>.
         '';
       };
 
@@ -316,8 +316,8 @@ in {
           client id (such as <literal>task 2.3.0</literal>).
 
           The values <literal>all</literal> or <literal>none</literal> have
-          special meaning. Any entry here overrides these in
-          <option>services.taskserver.client.allow</option>.
+          special meaning. Any entry here overrides those in
+          <option>services.taskserver.allowedClientIDs</option>.
         '';
       };
 
