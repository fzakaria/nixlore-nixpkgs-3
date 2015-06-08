From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernel build: copy vmlinux to $out
Date: Mon, 08 Jun 2015 20:23:02 +0000
Message-ID: <8228.c110126078@nixpkgs.nixlore.dev>
In-Reply-To: <8228@nixpkgs.nixlore.dev>
References: <8228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8228#issuecomment-110126078
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Size of vmlinux is 17M according to ls, 12M according to du. Looks like it is ~10% of the total kernel
build size.

$ ls -lh /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/vmlinux 
-r-xr-xr-x 1 root nixbld 17M Jan  1  1970 /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/vmlinux
$ du -sh /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/*
3.5M    /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/bzImage
169M    /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/lib
2.4M    /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/System.map
12M /nix/store/mwwa22w0farjvlyc037mnp628q1mykli-linux-3.18.13/vmlinux
