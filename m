From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc: doCheck: add the special case of 'buildPython'
Date: Sun, 10 Feb 2019 23:01:14 +0000
Message-ID: <55541.patch.685ea23eaff2@nixpkgs.nixlore.dev>
In-Reply-To: <55541@nixpkgs.nixlore.dev>
References: <55541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55541/commits/685ea23eaff291dc4e492231e132c1e23169a4f5
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 81bd4556193f..bd3f456cb809 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1358,10 +1358,14 @@ preBuild = ''
        but if <varname>doCheck</varname> is set to true, the check phase is
        usually executed. Thus you should set
 <programlisting>doCheck = true;</programlisting>
-       in the derivation to enable checks. The exception is cross compilation.
-       Cross compiled builds never run tests, no matter how
-       <varname>doCheck</varname> is set, as the newly-built program won't run
-       on the platform used to build it.
+       in the derivation to enable checks.
+      </para>
+      <para>
+       Take a note for special cases. Cross compiled builds never run tests,
+       because cross compiled result won't run on the build platform. And so
+       they ignore <varname>doCheck</varname>.
+       <function>buildPython*</function> functions by default set
+       <varname>doCheck</varname> to true.
       </para>
      </listitem>
     </varlistentry>
