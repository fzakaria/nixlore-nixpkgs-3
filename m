From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot customization for DSDT patch
Date: Tue, 03 Apr 2018 18:32:17 +0000
Message-ID: <38352.c378351418@nixpkgs.nixlore.dev>
In-Reply-To: <38352@nixpkgs.nixlore.dev>
References: <38352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38352#issuecomment-378351418
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @symphorien! That (`boot.initrd.prepend`) seems to work, with one minor adjustment: I had to quote the path I put in that list.

```
[jdl@mercury:~]$ dmesg | grep ACPI | grep supports
[    0.204938] ACPI: (supports S0 S3 S4 S5)
```

:tada:
