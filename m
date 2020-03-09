From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Mon, 09 Mar 2020 19:13:25 +0000
Message-ID: <82118.c596729457@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-596729457
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested execution of all binary files (usually in `./result/bin/`)

Even if not strictly an output binary, I tested `generate.sh` - both by running it via `bash ./generate.sh` on a Nix-less macOS setup (for convenience), and on the following Docker image (via Docker Machine / VirtualBox) - comparing the results for determinism:
```
FROM nixos/nix
RUN mkdir /workdir
ADD generate.sh /workdir/
ADD convertpackages.xsl convertsystemimages.xsl convertaddons.xsl /workdir/
CMD ["/workdir/generate.sh"]

docker run --rm --mount type=bind,src=/generated,dst=/workdir/generated -w /workdir <IMAGE-ID-HERE>
```
