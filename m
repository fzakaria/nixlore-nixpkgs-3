From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: increase disk to 50G
Date: Sat, 27 Oct 2018 23:23:10 +0000
Message-ID: <49317.c433663367@nixpkgs.nixlore.dev>
In-Reply-To: <49317@nixpkgs.nixlore.dev>
References: <49317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49317#issuecomment-433663367
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a warning raised by qemu at every build which does not prevent it but not ideal nonetheless:
```
WARNING: Image format was not specified for 'nixos.raw' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
````

The problem lies in [`qemuCommandLinux`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/vm/default.nix#L201)
It should state `format=raw,file=$diskImage` but only for raw images obviously...
If I think of a good way to do that I'll add a commit here.
