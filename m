From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: add tmpfs to root option
Date: Sat, 02 Jan 2027 11:14:38 +0000
Message-ID: <610514.patch.e3a695e61237@nixpkgs.nixlore.dev>
In-Reply-To: <610514@nixpkgs.nixlore.dev>
References: <610514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610514/commits/e3a695e612372cc9790e76720e4786c3ea92c0f5
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow boot.initrd.systemd.root to be set to "tmpfs", which passes
root=tmpfs on the kernel command line so systemd mounts a volatile
tmpfs root. This is useful together with mount.usr= to combine a
volatile root with a separate immutable /usr/.

Also describe the new value in the option description and document it
in the 27.05 release notes.
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/system/boot/systemd/initrd.nix      | 5 +++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 14bb6a22e7be..4a0c7d5ec178 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -169,6 +169,8 @@
 
 - The Limine boot menu layout can now be adjusted: {option}`boot.loader.limine.expandGenerations` controls whether the generation folders start expanded, and {option}`boot.loader.limine.extraEntriesPosition` can place {option}`boot.loader.limine.extraEntries` before the generation folders.
 
+- {option}`boot.initrd.systemd.root` now accepts `"tmpfs"` to mount a fresh {manpage}`tmpfs(5)` as the root file system, useful together with `mount.usr=` for a volatile root combined with an immutable `/usr/`.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 8ba140c33e50..aff2cf02f0fb 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -345,6 +345,7 @@ in
         lib.types.enum [
           "fstab"
           "gpt-auto"
+          "tmpfs"
         ]
       );
       default = "fstab";
@@ -364,6 +365,10 @@ in
         names of all partitions mounted through "gpt-auto" must be
         manually appended to `supportedFilesystems`.
 
+        When set to "tmpfs", systemd mounts a fresh {manpage}`tmpfs(5)`
+        as the root file system. The default size is 50% of maximum memory,
+        which can be changed by `rootflags=size=` from `boot.kernelParams`.
+
         If root shall be omitted, set this option to `null`.
       '';
     };
