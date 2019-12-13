From: "Max Bruckner" <max@maxbruckner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Add note about /usr/sbin and /sbin
Date: Fri, 13 Dec 2019 19:43:04 +0000
Message-ID: <75615.patch.be0555b8a84b@nixpkgs.nixlore.dev>
In-Reply-To: <75615@nixpkgs.nixlore.dev>
References: <75615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75615/commits/be0555b8a84b6c3813e58492f232a3714b891424
X-GitHub-Login: FSMaxB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An installation from Debian buster may fail without adding /usr/sbin to
$PATH because chroot is not in the PATH of a non-root user.
---
 .../manual/installation/installing-from-other-distro.xml   | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/installation/installing-from-other-distro.xml b/nixos/doc/manual/installation/installing-from-other-distro.xml
index 8ed45899fd7f..2947f9d5a0b9 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.xml
+++ b/nixos/doc/manual/installation/installing-from-other-distro.xml
@@ -161,6 +161,13 @@ nixpkgs https://nixos.org/channels/nixpkgs-unstable</screen>
      existing systems without the help of a rescue USB drive or similar.
     </para>
    </warning>
+   <note>
+    <para>
+     On some distributions there are separate PATHS for programs intended only for root.
+     In order for the installation to succeed, you might have to use <literal>PATH="$PATH:/usr/sbin:/sbin"</literal>
+     in the following command.
+    </para>
+   </note>
 <screen><prompt>$ </prompt>sudo PATH="$PATH" NIX_PATH="$NIX_PATH" `which nixos-install` --root /mnt</screen>
    <para>
     Again, please refer to the <literal>nixos-install</literal> step in
