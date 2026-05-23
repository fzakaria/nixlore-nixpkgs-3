From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Handle lvm cached volumes properly
Date: Sat, 23 May 2026 10:43:55 +0000
Message-ID: <15516.c4525086107@nixpkgs.nixlore.dev>
In-Reply-To: <15516@nixpkgs.nixlore.dev>
References: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516#issuecomment-4525086107
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same warning about "/usr/sbin/cache_check" being missing but for a non-boot volume that I tried to mount manually once the system was up and running.

running `vgchange -ay` causes:
> /usr/sbin/cache_check: execvp failed: No such file or directory
> WARNING: Check is skipped, please install recommended missing binary /usr/sbin/cache_check!

I suppose one of the LVM2 kernel modules may need to be patched or recompiled for it to look for cache_check somewhere else, as I keep getting this even after `pkgs.thin-provisioning-tools` is installed as a system package (which places it at `/run/current-system/sw/bin/cache_check`)

/cc @7c6f434c @ajs124 Do you know more about this issue by change?
