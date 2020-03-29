From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/fhs-environments: note that you don't need wrapGAppsHook
Date: Sun, 29 Mar 2020 18:34:55 +0000
Message-ID: <83705.patch.35faf0ae9cc6@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705/commits/35faf0ae9cc60cffe32ec333e3b9bd4e5e4aa1be
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/special/fhs-environments.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/builders/special/fhs-environments.xml b/doc/builders/special/fhs-environments.xml
index e7b81e97a23f..6adb4b03302e 100644
--- a/doc/builders/special/fhs-environments.xml
+++ b/doc/builders/special/fhs-environments.xml
@@ -119,4 +119,8 @@
  <para>
   Running <literal>nix-shell</literal> would then drop you into a shell with these libraries and binaries available. You can use this to run closed-source applications which expect FHS structure without hassles: simply change <literal>runScript</literal> to the application path, e.g. <filename>./bin/start.sh</filename> -- relative paths are supported.
  </para>
+
+ <para>
+  Additonally, the FHS builder links all relocated gsettings-schemas (the glib setup-hook moves them to share/gsettings-schemas/${name}/glib-2.0/schemas) to their standard FHS location. This means you don't need to wrap binaries with <literal>wrapGAppsHook</literal>.
+ </para>
 </section>
