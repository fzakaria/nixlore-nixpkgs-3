From: "Carlos D" <carlos.dagostino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/87] Expand on creating USB bootable for OS X
Date: Wed, 22 Mar 2017 01:13:35 +0000
Message-ID: <24192.patch.e6a02918ce04@nixpkgs.nixlore.dev>
In-Reply-To: <24192@nixpkgs.nixlore.dev>
References: <24192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24192/commits/e6a02918ce04f5c2cdda0983626753cd06ec0d3d
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing-usb.xml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing-usb.xml b/nixos/doc/manual/installation/installing-usb.xml
index a4b5dafbed16..dae733060569 100644
--- a/nixos/doc/manual/installation/installing-usb.xml
+++ b/nixos/doc/manual/installation/installing-usb.xml
@@ -11,7 +11,9 @@ a USB stick. You can use the <command>dd</command> utility to write the image:
 <command>dd if=<replaceable>path-to-image</replaceable>
 of=<replaceable>/dev/sdb</replaceable></command>. Be careful about specifying the
 correct drive; you can use the <command>lsblk</command> command to get a list of
-block devices.</para>
+block devices. If you're on OS X you can run <command>diskutil list</command>
+to see the list of devices; the device you'll use for the USB must be ejected
+before writing the image.</para>
 
 <para>The <command>dd</command> utility will write the image verbatim to the drive,
 making it the recommended option for both UEFI and non-UEFI installations. For
