From: =?utf-8?q?Ole_J=C3=B8rgen_Br=C3=B8nner?= <olejorgenb@yahoo.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add note about possible cause of rebase onto master failing
Date: Mon, 10 Jul 2017 21:22:22 +0000
Message-ID: <27292.patch.ab6c1292338a@nixpkgs.nixlore.dev>
In-Reply-To: <27292@nixpkgs.nixlore.dev>
References: <27292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27292/commits/ab6c1292338ad94d8022d4c29cd2e152d76011c1
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the branch parent is a cherry picked commit the rebase will fail.
---
 doc/submitting-changes.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index 0b09dffbb2d3..1481a4e0e8ac 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -179,6 +179,10 @@ Additional information.
 
 <listitem>
 <para>Rebase you branch against current <command>master</command>.</para>
+<note>
+  <para>If the rebase fails it might be because the commit from <command>nixos-version</command> happened to be cherry-picked (not an ancestor of master). This is usually mentioned in the commit message.</para>
+  <para>To correct: <command>git rebase --onto upstream/master &lt;SHA_FIRST_COMMIT&gt; HEAD</command> (Where <command>upstream</command> is the nixpkgs remote (not your fork))</para>
+</note>
 </listitem>
 </itemizedlist>
 </section>
@@ -329,4 +333,3 @@ the stone age.
 
 </section>
 </chapter>
-
