From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc: Add -e flag git cherry-pick and fix wording.
Date: Thu, 10 Dec 2015 18:32:55 +0000
Message-ID: <11609.patch.18b9e73059dd@nixpkgs.nixlore.dev>
In-Reply-To: <11609@nixpkgs.nixlore.dev>
References: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609/commits/18b9e73059dd34ecf4dc80134eb7be40490c8f0a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved wording by @vcunat, thanks a lot.

I personally always amend commits after cherry-picking, which has grown
into a bit of a habit and why I didn't notice the missing -e (suggested
by @mcmtroffaes) in the first place.

This is of course hereby added as well.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 doc/submitting-changes.xml | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/doc/submitting-changes.xml b/doc/submitting-changes.xml
index fab0205642ec..0b09dffbb2d3 100644
--- a/doc/submitting-changes.xml
+++ b/doc/submitting-changes.xml
@@ -308,9 +308,10 @@ Additional information.
   <itemizedlist>
     <listitem>
       <para>
-        If you're cherry-picking and/or commit to a stable release branch always
-        use <command>git cherry-pick -x</command> add a clear description about
-        the reason why this needs to be included in the release branch.
+        If you're cherry-picking a commit to a stable release branch, always use
+        <command>git cherry-pick -xe</command> and ensure the message contains a
+        clear description about why this needs to be included in the stable
+        branch.
       </para>
       <para>An example of a cherry-picked commit would look like this:</para>
       <screen>
