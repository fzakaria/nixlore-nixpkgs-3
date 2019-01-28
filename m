From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Mon, 28 Jan 2019 20:20:46 +0000
Message-ID: <54000.c458286240@nixpkgs.nixlore.dev>
In-Reply-To: <54000@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#issuecomment-458286240
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sed -i` tries to create a temporary file.

It can be observed even from `status` output:

```
Jan 28 23:18:29 nixos create_ap[16451]: Network Manager found, set wlp2s0f0 as unmanaged device... sed: couldn't open temporary file /etc/NetworkManager/sedW6bpNK: Permission denied
```

`# strace -f -o /tmp/strace.log -s 2048 -p 1 & systemctl start create_ap`

```
21764 openat(AT_FDCWD, "/etc/NetworkManager/sedd6IF0R", O_RDWR|O_CREAT|O_EXCL, 0600) = -1 EROFS (Read-only file system)
```

`/etc/NetworkManager/` is in `ReadWritePaths` at the moment.
