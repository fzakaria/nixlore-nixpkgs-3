From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Sat, 02 Jun 2018 18:38:01 +0000
Message-ID: <38808.c394107707@nixpkgs.nixlore.dev>
In-Reply-To: <38808@nixpkgs.nixlore.dev>
References: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808#issuecomment-394107707
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this to boot my VMs initially into 17.09 instead, which has the old nix which doesn't have memory problems: https://github.com/NixOS/nix/issues/1988#issuecomment-394053753

That way I can use nixops again against AWS, at least for the initial deployment (my deployment then itself puts nix 2.0 on it which still has memory issues but at least that one you can patch easily).

Right now I'm still having problems with `error: out of memory`. I tried the nix on commit 54b1c596435b0aaf3a2557652ad4bf74d5756514 which has a couple memory fixes but it still fails when I upload stuff to the target machine via SSH (in this case, with the `libvirt` nixops backend). So maybe only the HTTP substituter code was fixed to stream to disk so far.
