From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs mount fails when using ipfs service
Date: Wed, 30 Aug 2017 04:13:02 +0000
Message-ID: <28725.c325875120@nixpkgs.nixlore.dev>
In-Reply-To: <28725@nixpkgs.nixlore.dev>
References: <28725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28725#issuecomment-325875120
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  systemd.services.ipfs.path =  lib.mkForce [ pkgs.ipfs pkgs.fuse ];
```
gets past that but gets caught 
```
Aug 30 00:11:15 marvin ipfs[14089]: Error: fuse failed to access mountpoint /var/lib/ipfs/ipfs
Aug 30 00:11:15 marvin ipfs[14089]: 00:11:15.117 ERROR       node: error mounting: fusermount: exit status 1 mount_unix.go:101
Aug 30 00:11:15 marvin ipfs[14089]: 00:11:15.117 ERROR       node: error mounting: fusermount: exit status 1 mount_unix.go:97

```

i did create that directory and chmoded it for ipfs
