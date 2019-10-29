From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:25 +0000
Message-ID: <72244.patch.46bb8e43d314@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/46bb8e43d31405430538b380f0712e3cf76ef258
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/administration/cleaning-store.org  | 68 +++++++++++++++++++
 .../manual/administration/cleaning-store.xml  | 63 -----------------
 2 files changed, 68 insertions(+), 63 deletions(-)
 create mode 100644 nixos/doc/manual/administration/cleaning-store.org
 delete mode 100644 nixos/doc/manual/administration/cleaning-store.xml

diff --git a/nixos/doc/manual/administration/cleaning-store.org b/nixos/doc/manual/administration/cleaning-store.org
new file mode 100644
index 000000000000..e12178dab508
--- /dev/null
+++ b/nixos/doc/manual/administration/cleaning-store.org
@@ -0,0 +1,68 @@
+* Cleaning the Nix Store
+  :PROPERTIES:
+  :CUSTOM_ID: sec-nix-gc
+  :END:
+
+Nix has a purely functional model, meaning that packages are never
+upgraded in place. Instead new versions of packages end up in a
+different location in the Nix store (=/nix/store=). You should
+periodically run Nix's /garbage collector/ to remove old, unreferenced
+packages. This is easy:
+
+#+BEGIN_EXAMPLE
+  $ nix-collect-garbage
+#+END_EXAMPLE
+
+Alternatively, you can use a systemd unit that does the same in the
+background:
+
+#+BEGIN_EXAMPLE
+  # systemctl start nix-gc.service
+#+END_EXAMPLE
+
+You can tell NixOS in =configuration.nix= to run this unit automatically
+at certain points in time, for instance, every night at 03:15:
+
+#+BEGIN_EXAMPLE
+   = true;
+   = "03:15";
+#+END_EXAMPLE
+
+The commands above do not remove garbage collector roots, such as old
+system configurations. Thus they do not remove the ability to roll back
+to previous configurations. The following command deletes old roots,
+removing the ability to roll back to them:
+
+#+BEGIN_EXAMPLE
+  $ nix-collect-garbage -d
+#+END_EXAMPLE
+
+You can also do this for specific profiles, e.g.
+
+#+BEGIN_EXAMPLE
+  $ nix-env -p /nix/var/nix/profiles/per-user/eelco/profile --delete-generations old
+#+END_EXAMPLE
+
+Note that NixOS system configurations are stored in the profile
+=/nix/var/nix/profiles/system=.
+
+Another way to reclaim disk space (often as much as 40% of the size of
+the Nix store) is to run Nix's store optimiser, which seeks out
+identical files in the store and replaces them with hard links to a
+single copy.
+
+#+BEGIN_EXAMPLE
+  $ nix-store --optimise
+#+END_EXAMPLE
+
+Since this command needs to read the entire Nix store, it can take quite
+a while to finish.
+
+* NixOS Boot Entries
+  :PROPERTIES:
+  :CUSTOM_ID: sect-nixos-gc-boot-entries
+  :END:
+
+If your =/boot= partition runs out of space, after clearing old profiles
+you must rebuild your system with =nixos-rebuild= to update the =/boot=
+partition and clear space.
diff --git a/nixos/doc/manual/administration/cleaning-store.xml b/nixos/doc/manual/administration/cleaning-store.xml
deleted file mode 100644
index 526803e429ba..000000000000
--- a/nixos/doc/manual/administration/cleaning-store.xml
+++ /dev/null
@@ -1,63 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-        xmlns:xlink="http://www.w3.org/1999/xlink"
-        xmlns:xi="http://www.w3.org/2001/XInclude"
-        version="5.0"
-        xml:id="sec-nix-gc">
- <title>Cleaning the Nix Store</title>
- <para>
-  Nix has a purely functional model, meaning that packages are never upgraded
-  in place. Instead new versions of packages end up in a different location in
-  the Nix store (<filename>/nix/store</filename>). You should periodically run
-  Nix’s <emphasis>garbage collector</emphasis> to remove old, unreferenced
-  packages. This is easy:
-<screen>
-<prompt>$ </prompt>nix-collect-garbage
-</screen>
-  Alternatively, you can use a systemd unit that does the same in the
-  background:
-<screen>
-<prompt># </prompt>systemctl start nix-gc.service
-</screen>
-  You can tell NixOS in <filename>configuration.nix</filename> to run this unit
-  automatically at certain points in time, for instance, every night at 03:15:
-<programlisting>
-<xref linkend="opt-nix.gc.automatic"/> = true;
-<xref linkend="opt-nix.gc.dates"/> = "03:15";
-</programlisting>
- </para>
- <para>
-  The commands above do not remove garbage collector roots, such as old system
-  configurations. Thus they do not remove the ability to roll back to previous
-  configurations. The following command deletes old roots, removing the ability
-  to roll back to them:
-<screen>
-<prompt>$ </prompt>nix-collect-garbage -d
-</screen>
-  You can also do this for specific profiles, e.g.
-<screen>
-<prompt>$ </prompt>nix-env -p /nix/var/nix/profiles/per-user/eelco/profile --delete-generations old
-</screen>
-  Note that NixOS system configurations are stored in the profile
-  <filename>/nix/var/nix/profiles/system</filename>.
- </para>
- <para>
-  Another way to reclaim disk space (often as much as 40% of the size of the
-  Nix store) is to run Nix’s store optimiser, which seeks out identical files
-  in the store and replaces them with hard links to a single copy.
-<screen>
-<prompt>$ </prompt>nix-store --optimise
-</screen>
-  Since this command needs to read the entire Nix store, it can take quite a
-  while to finish.
- </para>
- <section xml:id="sect-nixos-gc-boot-entries">
-  <title>NixOS Boot Entries</title>
-
-  <para>
-   If your <filename>/boot</filename> partition runs out of space, after
-   clearing old profiles you must rebuild your system with
-   <literal>nixos-rebuild</literal> to update the <filename>/boot</filename>
-   partition and clear space.
-  </para>
- </section>
-</chapter>
