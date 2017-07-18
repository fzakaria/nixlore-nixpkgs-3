From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: fix fusermount: executable file not found
Date: Tue, 18 Jul 2017 08:05:57 +0000
Message-ID: <27437.c315989696@nixpkgs.nixlore.dev>
In-Reply-To: <27437@nixpkgs.nixlore.dev>
References: <27437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27437#issuecomment-315989696
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @fpletz

With :
```nix
nativeBuildInputs = [ makeWrapper ];

preFixup = ''
  wrapProgram $bin/bin/ipfs --prefix PATH : "${stdenv.lib.makeBinPath [ fuse ]}"
'';
```
build is ok but I have this error :
```
nix-shell -I nixpkgs=/home/alex/src/nixpkgs --pure -p ipfs
ipfs mount -f /tmp/ipfs -n /tmp/ipns
Error: fuse failed to access mountpoint /tmp/ipfs 
```
In strace "ipfs mount", there are `futex(0x1460b10, FUTEX_WAIT, 0, NULL)   = -1 EAGAIN (Resource temporarily unavailable)` ...

> [...]
> [pid 10209] getsockname(4,  <unfinished ...>
> [pid 10215] futex(0xc4201d8510, FUTEX_WAIT, 0, NULL <unfinished ...>
> [pid 10209] <... getsockname resumed> {sa_family=AF_INET, sin_port=htons(45100), sin_addr=inet_addr("127.0.0.1")}, [112->16]) = 0
> [pid 10209] getpeername(4, {sa_family=AF_INET, sin_port=htons(5001), sin_addr=inet_addr("127.0.0.1")}, [112->16]) = 0
> [pid 10209] setsockopt(4, SOL_TCP, TCP_NODELAY, [1], 4) = 0
> [pid 10209] setsockopt(4, SOL_SOCKET, SO_KEEPALIVE, [1], 4) = 0
> [pid 10209] setsockopt(4, SOL_TCP, TCP_KEEPINTVL, [30], 4) = 0
> [pid 10209] setsockopt(4, SOL_TCP, TCP_KEEPIDLE, [30], 4) = 0
> [pid 10209] futex(0xc4201d8510, FUTEX_WAKE, 1) = 1
> [pid 10215] <... futex resumed> )       = 0
> [pid 10215] futex(0xc4204fe910, FUTEX_WAKE, 1) = 1
> [pid 10209] write(4, "POST /api/v0/mount?encoding=json"..., 251 <unfinished ...>
> [pid 10214] <... futex resumed> )       = 0
> [...]
> [pid 10209] futex(0xc42002e910, FUTEX_WAIT, 0, NULL <unfinished ...>
> [pid 10215] <... read resumed> 0xc42029c000, 4096) = -1 EAGAIN (Resource temporarily unavailable)
> [pid 10215] futex(0xc4201d8510, FUTEX_WAIT, 0, NULL <unfinished ...>
> [pid 10214] <... pselect6 resumed> )    = 0 (Timeout)
> [...]
> Error: fuse failed to access mountpoint /tmp/ipfs
> [...]

and tcpdump return ipfs daemon return 500 with a POST on 127.0.0.1:5001

> G...G...POST /api/v0/mount?encoding=json&f=%2Ftmp%2Fipfs&n=%2Ftmp%2Fipns&stream-channels=true HTTP/1.1
> Host: 127.0.0.1:5001
> User-Agent: /go-ipfs/0.4.10/
> Connection: close
> Content-Length: 0
> Content-Type: application/octet-stream
> Accept-Encoding: gzip
>
> 09:44:32.756757 IP localhost.commplex-link > localhost.45832: Flags [P.], seq 1:457, ack 252, win 350, options [nop,nop,TS val1191458217 ecr 1191456494], length 456
> E...c.@.@..8..............M.m......^.......
> G.5.G...HTTP/1.1 500 Internal Server Error
> Access-Control-Allow-Headers: X-Stream-Output, X-Chunked-Output, X-Content-Length
> Access-Control-Expose-Headers: X-Stream-Output, X-Chunked-Output, X-Content-Length
> Content-Type: application/json
> Server: go-ipfs/0.4.10
> Trailer: X-Stream-Error
> Vary: Origin
> Date: Tue, 18 Jul 2017 07:44:32 GMT
> Connection: close
> Transfer-Encoding: chunked
> 42
> {"Message":"fuse failed to access mountpoint /tmp/ipfs","Code":0}

`ipfs daemon` return this log :

> 09:51:54.739 ERROR       node: error mounting: fusermount: exit status 1 mount_unix.go:87
> 09:51:54.739 ERROR       node: error mounting: fusermount: exit status 1 mount_unix.go:91

https://github.com/ipfs/go-ipfs/blob/master/fuse/node/mount_unix.go#L87
https://github.com/ipfs/go-ipfs/blob/master/fuse/node/mount_unix.go#L91

The err1 and err2 refer to the two files :

https://github.com/ipfs/go-ipfs/blob/master/fuse/ipns/mount_unix.go
https://github.com/ipfs/go-ipfs/blob/master/fuse/readonly/mount_unix.go
