From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos: add release notes for glibc default locale
Date: Thu, 09 May 2019 17:48:47 +0000
Message-ID: <61202.patch.9b218d17dde2@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202/commits/9b218d17dde22e2c0d9965ebf63af6c7b0507367
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 53f5b8bb7321..8ac2e9ab6f26 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -318,6 +318,18 @@
      The <literal>mercurial</literal> <literal>httpd.extraSubservice</literal> has been removed from nixpkgs due to lack of maintainer.
     </para>
    </listitem>
+   <listitem>
+     <para>
+       The default locale used by Glibc is now
+       <literal>C.UTF-8</literal> instead of <literal>C</literal>.
+       This means that unicode works in Nix builders out of the box.
+       The previous behavior can be restored by setting
+       <literal>LANG="C"</literal>. More information on these settings
+       is available in the Glibc manual at <link
+       xlink:href="https://www.gnu.org/software/libc/manual/html_node/Locale-Categories.html">
+       7.3 Locale Categories</link>.
+     </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
