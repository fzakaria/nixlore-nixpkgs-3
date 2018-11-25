From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: 0.0.13 -> 0.0.14
Date: Sun, 25 Nov 2018 14:29:09 +0000
Message-ID: <50757.c441444640@nixpkgs.nixlore.dev>
In-Reply-To: <50757@nixpkgs.nixlore.dev>
References: <50757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50757#issuecomment-441444640
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They corrected their archives.
Bad news is you need to correct the SHA hash. Good news is you can remove your unpackPhase and stick to the previous `sourceRoot = ".";`

Also I tested building without `chmod u+x $out/bin/Marp` in the postFixup hook and the file seems to have the necessary rights after install in the nix store:
```shell
$ ll ./result/bin/
total 4
lrwxrwxrwx 1 root root 69  1 janv.  1970 Marp -> /nix/store/ax7c2jnlb2fjkmancw1jai4m7a02ylfm-marp-0.0.14/lib/marp/Marp
```
