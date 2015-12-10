From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] doc: More strict commit policy for stable branch.
Date: Thu, 10 Dec 2015 18:32:51 +0000
Message-ID: <11609.patch.52b11a07cf8a@nixpkgs.nixlore.dev>
In-Reply-To: <11609@nixpkgs.nixlore.dev>
References: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609/commits/52b11a07cf8ab19a938e6e9cbae0a8917063b7f1
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation behind this was a cherry-pick of c204036 to the release
branch, which broke evaluation. Now I've cherry-picked another commit
which was needed by c204036 (58e9440) because otherwise evaluation would
fail.

I by myself didn't state a reason at the time where I was cherry-picking
the commit but figured that I should have done so after being noted by
@Lethalman about a related work that removes the changes in the commit I
have cherry-picked.

Long story short: If we cherry-pick stuff to any of the release
branches, we should explicitly state the reasons *why* we did so.

Not only because reviewers spend less time wondering about the
introduced changes but to give the committer time to rethink about
whether it really *is* necessary to include the change to a supposedly
stable branch.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 doc/submitting-changes.xml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index 0fd1954c528b..3996e0b2e199 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -276,6 +276,24 @@ Additional information.
 <listitem>
 <para>When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people's installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from @edolstra.</para>
 </listitem>
+
+<listitem>
+<para>If you're cherry-picking and/or commit to a stable release branch, add a
+      clear description about the reason this needs to be included in the
+      release branch.
+</para>
+<para>An example of a cherry-picked commit would look like this:</para>
+<screen>
+nixos: Refactor the world.
+
+The original commit message describing the reason why the world was torn apart.
+
+Cherry-picked-from: abcdef
+Cherry-pick-reason: I just had a gut feeling that this would also be wanted by
+                    people from the stone age.
+</screen>
+</listitem>
+
 </itemizedlist>
 
 </section>
