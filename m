From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 00:10:24 +0000
Message-ID: <599530.c7718340793@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#issuecomment-7718340793
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215001024.V2J4gSHbTkF-k9kHlMA_9N5Cm19ecaPs2EbF2THjUh4@z>

> Making it require 16x more RAM, including while decompressing (I think?), doesn't seem like the best, but the others sound good.

It's 16x RAM while both compressing and decompressing: I don't think 128MiB is a big ask though considering actually evaluating anything in the decompressed nixpkgs source tree will take more than that:

```console
$ \time -v nix eval '.#intel-llvm.meta.license' |& grep 'Maximum resident set size'
	Maximum resident set size (kbytes): 449692
$ numfmt --from-unit Ki --to-unit Mi 449692
440
```
