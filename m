From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Fri, 21 May 2021 15:04:27 +0000
Message-ID: <85073.c846017179@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-846017179
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this in the VM (pstore is not present there). And I fixed it just by `umount` and running rebuild again. Now everything works. So I would expect we could've avoided this in the future with simple check in `ExecStartPre` that does `umount` in case it is mounted (for the specific use case when someone/something did mount pstore)
