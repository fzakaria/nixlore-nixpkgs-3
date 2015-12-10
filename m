From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc: Split commit-policy into sections by branch.
Date: Thu, 10 Dec 2015 18:32:54 +0000
Message-ID: <11609.patch.146503262438@nixpkgs.nixlore.dev>
In-Reply-To: <11609@nixpkgs.nixlore.dev>
References: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609/commits/14650326243866d499f8a371bbaf05bee9b357fd
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it a bit easier to find the rules that apply to a particular
branch only, apart from the rules that apply for all branches.

In the long term this is to structure the documentation so that we also
have a full textual descriptions instead of just itemized lists.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 doc/submitting-changes.xml | 76 ++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 23 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index e130aade455f..fab0205642ec 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -262,39 +262,69 @@ Additional information.
 </listitem>
 
 <listitem>
-<para>Master should only see non-breaking commits that do not cause mass rebuilds.</para>
-</listitem>
-
-<listitem>
-<para>Staging should only see non-breaking mass-rebuild commits. That means it's not to be used for testing, and changes must have been well tested already. <link xlink:href="http://comments.gmane.org/gmane.linux.distributions.nixos/13447">Read policy here</link>.</para>
+<para>When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people's installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from @edolstra.</para>
 </listitem>
+</itemizedlist>
 
-<listitem>
-<para>If staging is already in a broken state, please refrain from adding extra new breakages. Stabilize it for a few days, merge into master, then resume development on staging. <link xlink:href="http://hydra.nixos.org/jobset/nixpkgs/staging#tabs-evaluations">Keep an eye on the staging evaluations here</link>. If any fixes for staging happen to be already in master, then master can be merged into staging.</para>
-</listitem>
+<section>
+  <title>Master branch</title>
+
+  <itemizedlist>
+    <listitem>
+      <para>
+        It should only see non-breaking commits that do not cause mass rebuilds.
+      </para>
+    </listitem>
+  </itemizedlist>
+</section>
 
-<listitem>
-<para>When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people's installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from @edolstra.</para>
-</listitem>
+<section>
+  <title>Staging branch</title>
+
+  <itemizedlist>
+    <listitem>
+      <para>
+        It's only for non-breaking mass-rebuild commits. That means it's not to
+        be used for testing, and changes must have been well tested already.
+        <link xlink:href="http://comments.gmane.org/gmane.linux.distributions.nixos/13447">Read policy here</link>.
+      </para>
+    </listitem>
+    <listitem>
+      <para>
+        If the branch is already in a broken state, please refrain from adding
+        extra new breakages. Stabilize it for a few days, merge into master,
+        then resume development on staging.
+        <link xlink:href="http://hydra.nixos.org/jobset/nixpkgs/staging#tabs-evaluations">Keep an eye on the staging evaluations here</link>.
+        If any fixes for staging happen to be already in master, then master can
+        be merged into staging.
+      </para>
+    </listitem>
+  </itemizedlist>
+</section>
 
-<listitem>
-<para>If you're cherry-picking and/or commit to a stable release branch always
-       use <command>git cherry-pick -x</command> add a clear description about
-       the reason why this needs to be included in the release branch.
-</para>
-<para>An example of a cherry-picked commit would look like this:</para>
-<screen>
+<section>
+  <title>Stable release branches</title>
+
+  <itemizedlist>
+    <listitem>
+      <para>
+        If you're cherry-picking and/or commit to a stable release branch always
+        use <command>git cherry-pick -x</command> add a clear description about
+        the reason why this needs to be included in the release branch.
+      </para>
+      <para>An example of a cherry-picked commit would look like this:</para>
+      <screen>
 nixos: Refactor the world.
 
 The original commit message describing the reason why the world was torn apart.
 
 (cherry picked from commit abcdef)
 Reason: I just had a gut feeling that this would also be wanted by people from
-        the stone age.
-</screen>
-</listitem>
-
-</itemizedlist>
+the stone age.
+      </screen>
+    </listitem>
+  </itemizedlist>
+</section>
 
 </section>
 </chapter>
