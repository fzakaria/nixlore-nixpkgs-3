From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Thu, 02 Jan 2020 10:55:54 +0000
Message-ID: <76690.c570175066@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-570175066
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that those lines *are* getting run, which I've verified using this patch:
```diff
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index a09c5dc4761..c7540acaef7 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -518,6 +518,8 @@ my $efiTarget = getEfiTarget();
 # Append entries detected by os-prober
 if (get("useOSProber") eq "true") {
     my $targetpackage = ($efiTarget eq "no") ? $grub : $grubEfi;
+    print $targetpackage;
+    system(get("shell"), "-c", "echo Hello from install-grub.pl");
     system(get("shell"), "-c", "pkgdatadir=$targetpackage/share/grub $targetpackage/etc/grub.d/30_os-prober >> $tmpFile");
 }
```

**Edit:** `30_os-prober` exits on line 41, because there's no os-prober output.
```bash
OSPROBED="`os-prober | tr ' ' '^' | paste -s -d ' '`"
if [ -z "${OSPROBED}" ] ; then
  # empty os-prober output, nothing doing
  exit 0
fi
```

**Edit 2:** I've added part of the system journal to the gist.
