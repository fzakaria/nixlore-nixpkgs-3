From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual: mention symlinkJoin in multiple-outputs section
Date: Mon, 12 Mar 2018 22:57:47 +0000
Message-ID: <36886.patch.ed1457118115@nixpkgs.nixlore.dev>
In-Reply-To: <36886@nixpkgs.nixlore.dev>
References: <36886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36886/commits/ed14571181151407c75c0c36c476bac23a06840a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/multiple-output.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
index 040c12c92913..f9003786d388 100644
--- a/doc/multiple-output.xml
+++ b/doc/multiple-output.xml
@@ -101,6 +101,13 @@
    contain <varname>$outputBin</varname> and <varname>$outputLib</varname> are
    also added. (See <xref linkend="multiple-output-file-type-groups" />.)
   </para>
+
+  <para>
+   In some cases it may be desirable to combine different outputs under a
+   single store path. A function <literal>symlinkJoin</literal> can be used to
+   do this. (Note that it may negate some closure size benefits of using a
+   multiple-output package.)
+  </para>
  </section>
  <section>
   <title>Writing a split derivation</title>
