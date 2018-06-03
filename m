From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Sun, 03 Jun 2018 20:03:19 +0000
Message-ID: <41426.c394187427@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-394187427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to strace it also finds all kontact plugins in the service directory:

```
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontactconfig.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5847, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=9, ...}) = 0
openat(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/todoplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=6754, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/summaryplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5390, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/kmailplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5172, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/specialdatesplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5416, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/journalplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5548, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/korganizerplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5625, ...}) = 0
statx(AT_FDCWD, "/home/joerg/.nix-profile/share/kservices5/kontact/kaddressbookplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5788, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=8, ...}) = 0
openat(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/kmailplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5172, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/specialdatesplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5416, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/korganizerplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5625, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/todoplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=6754, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/summaryplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5390, ...}) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/kservices5/kontact/journalplugin.desktop", AT_STATX_SYNC_AS_STAT, STATX_ALL, {stx_mask=STATX_BASIC_STATS, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=5548, ...}) = 0
```
