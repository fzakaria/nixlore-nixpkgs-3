From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Sun, 16 Oct 2022 00:40:10 +0000
Message-ID: <82131.c1279860431@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#issuecomment-1279860431
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `github:Ericson2314/nixpkgs/bsd-cross#pkgsCross.x86_64-freebsd.hello` on a arch machine without sandboxing enabled, and got some _interesting_ output:

```
...
compat> rm: cannot remove '/usr/bin/ppmtopjxl': Permission denied
compat> rm: cannot remove '/usr/bin/nvidia-cuda-mps-control': Permission denied
compat> rm: cannot remove '/usr/bin/weston-simple-shm': Permission denied
compat> rm: cannot remove '/usr/bin/pamdice': Permission denied
compat> rm: cannot remove '/usr/bin/eqn2graph': Permission denied
compat> rm: cannot remove '/usr/bin/curl': Permission denied
compat> rm: cannot remove '/usr/bin/gsdj': Permission denied
...
```

It seems like it tried to clean the `/usr/bin` directory on host the machine
