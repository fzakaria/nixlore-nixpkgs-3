From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=9A=A8_New_commits_are_not_being_built_by_Hydra,_and_?= =?utf-8?q?channels_updates_are_stopped_due_to_a_down_database_server._?= =?utf-8?q?=F0=9F=9A=A8?=
Date: Fri, 20 Dec 2019 21:24:15 +0000
Message-ID: <76106.c568093096@nixpkgs.nixlore.dev>
In-Reply-To: <76106@nixpkgs.nixlore.dev>
References: <76106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76106#issuecomment-568093096
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gzip` was a bad choice, so I switched to `lz4`, which isn't taking 100% of a core:

`pv /dev/md127 | lz4 | mbuffer -q | ssh «remote» 'mbuffer -q | lz4 -d > /hydradbrecv/storage/dd'`

transferring at roughly 350MiB/s, with an ETA of about 30m.

The receiving end is a ZFS pool:

```
# zpool iostat -v 1
                                     capacity     operations     bandwidth
pool                               alloc   free   read  write   read  write
---------------------------------  -----  -----  -----  -----  -----  -----
hydradbrecv                        2.76G   885G      0  2.17K      0   118M
  mirror                           1.38G   443G      0  1.12K      0  59.5M
    pci-0000:01:00.0-scsi-0:0:1:0      -      -      0    572      0  29.8M
    pci-0000:01:00.0-scsi-0:0:2:0      -      -      0    579      0  29.8M
  mirror                           1.38G   443G      0  1.04K      0  58.1M
    pci-0000:01:00.0-scsi-0:0:3:0      -      -      0    531      0  29.1M
    pci-0000:01:00.0-scsi-0:0:4:0      -      -      0    535      0  29.1M
---------------------------------  -----  -----  -----  -----  -----  -----

```
