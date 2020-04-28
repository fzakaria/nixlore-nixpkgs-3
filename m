From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unstable channel] Compilation error "error: unknown type name 'time_t'" in `exfat` package
Date: Tue, 28 Apr 2020 12:16:28 +0000
Message-ID: <86004.c620568503@nixpkgs.nixlore.dev>
In-Reply-To: <86004@nixpkgs.nixlore.dev>
References: <86004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86004#issuecomment-620568503
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this is broken on 5.6, presumably due to the year 2038 changes. However, you are trying to build a the module for 5.6, which already contains the staging exfat driver:
```
$ zgrep EXFAT /proc/config.gz
CONFIG_STAGING_EXFAT_FS=m
CONFIG_STAGING_EXFAT_DISCARD=y
# CONFIG_STAGING_EXFAT_DELAYED_SYNC is not set
# CONFIG_STAGING_EXFAT_KERNEL_DEBUG is not set
# CONFIG_STAGING_EXFAT_DEBUG_MSG is not set
CONFIG_STAGING_EXFAT_DEFAULT_CODEPAGE=437
CONFIG_STAGING_EXFAT_DEFAULT_IOCHARSET="utf8"
```
So on 5.6 (and even on older till 5.4) you should be able to mount and use exfat without the kernel module.
