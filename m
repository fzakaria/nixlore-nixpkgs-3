From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/zfs: mention trim support in the release notes
Date: Mon, 07 Oct 2019 09:47:29 +0000
Message-ID: <70601.patch.12880e57e173@nixpkgs.nixlore.dev>
In-Reply-To: <70601@nixpkgs.nixlore.dev>
References: <70601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70601/commits/12880e57e173379ba094d0dd9815f262248729d8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2003.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 7c234d004602..ab0951e831ce 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -38,6 +38,10 @@
    </listitem>
    <listitem>
      <para>
+       By default zfs pools will now be trimmed on a weekly basis.
+       Trimming is only done on supported devices (i.e. NVME or SSDs)
+       and should improve throughput and lifetime of these devices.
+       It is controlled by the <varname>services.zfs.trim.enable</varname> varname.
        The zfs scrub service (<varname>services.zfs.autoScrub.enable</varname>)
        and the zfs autosnapshot service (<varname>services.zfs.autoSnapshot.enable</varname>)
        are now only enabled if zfs is set in <varname>config.boot.initrd.supportedFilesystems</varname> or
