From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doc: Improve cherry-picked commit message example.
Date: Thu, 10 Dec 2015 18:32:52 +0000
Message-ID: <11609.patch.b425fc75317c@nixpkgs.nixlore.dev>
In-Reply-To: <11609@nixpkgs.nixlore.dev>
References: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609/commits/b425fc75317c6be09248bb06bc0acc30ab92c462
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using Cherry-picked-from and Cherry-pick-reason because it looked
more consistent in the commit message.

But as @edolstra mentioned, git cherry-pick -x already provides a
message, which would be inconsistent of course.

However, looking at it from a more "big picture"ish perspective, the
"(cherry picked from commit ...)" is a standard Git message so it
probably is a better idea to leave it like that for consistency with
other cherry picks.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 doc/submitting-changes.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index 3996e0b2e199..c2ddce9bfb9e 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -288,9 +288,9 @@ nixos: Refactor the world.
 
 The original commit message describing the reason why the world was torn apart.
 
-Cherry-picked-from: abcdef
-Cherry-pick-reason: I just had a gut feeling that this would also be wanted by
-                    people from the stone age.
+(cherry picked from commit abcdef)
+Reason: I just had a gut feeling that this would also be wanted by people from
+        the stone age.
 </screen>
 </listitem>
 
