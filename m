From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 233
Date: Mon, 04 Sep 2017 01:18:26 +0000
Message-ID: <24497.c326845865@nixpkgs.nixlore.dev>
In-Reply-To: <24497@nixpkgs.nixlore.dev>
References: <24497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24497#issuecomment-326845865
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tokudan it "works" with hybrid mode if you set the permissions on the cgroup. I manually run this script once after bootup:

```sh
#!/usr/bin/env bash

set -euo pipefail

uid=$(id -u)

cgroups=(/sys/fs/cgroup/unified/user.slice/user-${uid}.slice/cgroup.procs
         /sys/fs/cgroup/user.slice/user-${uid}.slice/cgroup.procs)

found=0
for file in ${cgroups[@]} ; do
  if [ -e $file ] ; then
    found=1
    sudo chown ${uid}:root $file
    sudo chmod g+w         $file
  fi
done

if [ $found -eq 0 ] ; then
  echo "Unable to find cgroup file. Aborting..."
  exit 1
fi

systemctl --user reset-failed

```
