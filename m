From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Tue, 11 Feb 2020 19:07:41 +0000
Message-ID: <79548.c584800203@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-584800203
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scalavision I haven't managed to reproduce the issue you are reporting with nix (not on NixOS currently). Do you have a test-case you can share?

When I try to use, for instance, `HTSeq` it builds without `cython`.

For instance `nix-shell '<nixpkgs_dev>' --pure -p python37Packages.HTSeq --run python` where `nixpkgs_dev` is a checkout of nixpkgs commit c49da6435f3 (after your `host os` metadata).

`pysam` builds fine here as well...
