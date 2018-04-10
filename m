From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/61] nixos/manual: add 18.09 release notes for PostgreSQL
Date: Tue, 10 Apr 2018 18:24:01 +0000
Message-ID: <38698.patch.fafa88f0dae3@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/fafa88f0dae305e87fe8853aded5990a1d5d11fe
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/doc/manual/release-notes/rl-1809.xml | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index 9ec465d8955e..6006ba9760be 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -18,6 +18,30 @@
   </para>
 
   <itemizedlist>
+   <listitem>
+     <para>
+       The PostgreSQL server infrastructure has been greatly improved and is
+       much easier to use. Extensions are always built against the correct
+       version of the server without overrides. Server versions are exposed as
+       "sets" of packages along with their compatible extensions, which are all
+       compiled and checked continuously. This means you can now use extensions
+       like plv8 with any PostgreSQL version without compiling anything.
+       Extensions expressions are easier to write, and new extensions are
+       available: <literal>cstore_fdw</literal>, <literal>pg_cron</literal>,
+       <literal>postgres-hll</literal>, and <literal>postgres-topn</literal>.
+     </para>
+     <para>
+       NixOS 18.09 is the last release that will offer PostgreSQL 9.3 as a
+       server option. 9.3 will reach its 5-year End of Life in September 2018;
+       the NixOS 18.09 branch will see no updates at all to PostgreSQL 9.3. It
+       will only be available to keep existing servers running, so they may be
+       migrated to new versions.
+     </para>
+     <para>
+       PostgreSQL 10 is now the default option for new NixOS 18.09
+       installations.
+     </para>
+   </listitem>
    <listitem>
      <para>
        Support for wrapping binaries using <literal>firejail</literal> has been
