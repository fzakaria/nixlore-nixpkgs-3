From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/88] nixos/doc: Add stub chapter for storage config
Date: Sun, 25 Dec 2016 06:10:41 +0000
Message-ID: <21403.patch.c32d4097fe7f@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/c32d4097fe7f04090efa6ecc77437e1c0b9fc293
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently only contains a small warning about the options being
experimental and is going to be written as we go with refactoring the
storage module.

Note that I've put it to be included *before* file-systems.xml because
the storage configuration also includes setting various fileSystems.*
options.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/doc/manual/configuration/configuration.xml |  1 +
 nixos/doc/manual/configuration/storage.xml       | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/storage.xml

diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
index 448e2a932e91..6953403859ef 100644
--- a/nixos/doc/manual/configuration/configuration.xml
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -19,6 +19,7 @@ effect after you run <command>nixos-rebuild</command>.</para>
 <xi:include href="config-syntax.xml" />
 <xi:include href="package-mgmt.xml" />
 <xi:include href="user-mgmt.xml" />
+<xi:include href="storage.xml" />
 <xi:include href="file-systems.xml" />
 <xi:include href="x-windows.xml" />
 <xi:include href="networking.xml" />
diff --git a/nixos/doc/manual/configuration/storage.xml b/nixos/doc/manual/configuration/storage.xml
new file mode 100644
index 000000000000..a551125c7327
--- /dev/null
+++ b/nixos/doc/manual/configuration/storage.xml
@@ -0,0 +1,12 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="ch-storage">
+
+<title>Storage configuration</title>
+
+<warning><para>The <option>storage.*</option> options are experimental
+and are subject to change without a deprecation phase.</para></warning>
+
+</chapter>
