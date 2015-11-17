From: "Miko4" <miko498@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Emphasize the meaning of "source $stdenv/setup" and add a hint to preConfigure
Date: Tue, 17 Nov 2015 17:31:27 +0000
Message-ID: <11100.patch.5cc2baf72ebd@nixpkgs.nixlore.dev>
In-Reply-To: <11100@nixpkgs.nixlore.dev>
References: <11100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11100/commits/5cc2baf72ebd4a04ae316824b2a0ba00c895918b
X-GitHub-Login: Miko4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 6bb1002a4c67..6d2636892c2c 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -100,9 +100,10 @@ where the builder can do anything it wants, but typically starts with
 source $stdenv/setup
 </programlisting>
 
-to let <literal>stdenv</literal> set up the environment (e.g., process
-the <varname>buildInputs</varname>).  If you want, you can still use
-<literal>stdenv</literal>’s generic builder:
+to let <literal>stdenv</literal> set up the environment. If this is
+not the case, the <varname>buildInputs</varname> are not aviable.  If
+you want, you can still use <literal>stdenv</literal>’s generic
+builder:
 
 <programlisting>
 source $stdenv/setup
@@ -120,6 +121,11 @@ installPhase() {
 genericBuild
 </programlisting>
 
+Sometimes the generics builder does almost the right thing, but
+additional commands have to be run before or after the build. The
+<varname>preConfigure</varname> and <varname>postConfigure</varname>
+Hooks are convient ways to do that.
+
 </para>
 
 </section>
