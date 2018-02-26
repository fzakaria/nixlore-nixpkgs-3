From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_udisks2:_2.1.6_=E2=86=92_2.7.6?=
Date: Mon, 26 Feb 2018 09:17:03 +0000
Message-ID: <35551.c368436352@nixpkgs.nixlore.dev>
In-Reply-To: <35551@nixpkgs.nixlore.dev>
References: <35551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35551#issuecomment-368436352
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, the missing `dosfstools` totally explains why I was still having problems with `mkfs.vfat`, thanks for finding this :-)

I quickly skimmed over `libblockdev`, filesystem-specific tools are configured in `src/plugins/fs/` (we should have all those covered, and all `g_spawn_*` calls have `G_SPAWN_SEARCH_PATH` set, so calling udisks with the currect assembled `PATH` should be enough).

Whats still missing is other parts in which `libblockdev` related to the block devices itself:

 - `mdadm`
 - `lvm2` (`dmsetup`, `vgcreate` and friends) 
 - `bcache-tools` (`make-bcache`)
 - `multipath-tools`

Those could simply added to the path. I'm still not sure on whether to prefer patching via `@path@` or the use of `wrapProgram`, but thats personal preference ;-)

There's also src/plugins/s390.c with hardcoded paths (filed upstream PR at https://github.com/storaged-project/libblockdev/pull/326). 
We currently lack the userspace tools `dasdfmt`,`chccwdev` (https://github.com/ibm-s390-tools/s390-tools), `dasd_cio_free`, `zfcp_cio_free` (might be symlinks to [device_cio_free](https://github.com/gooselinux/s390utils/blob/139d53d33f6b48be236be7ecd52062d5725e9445/device_cio_free), so I'm unsure about packaging those. Any z Systems NixOS users around? :-D
