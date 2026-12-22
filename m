From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/update-typst-packages: various improvements
Date: Tue, 22 Dec 2026 05:22:28 +0000
Message-ID: <596281.c7938252014@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281#issuecomment-7938252014
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it took me so long. I ran it and it did error. Since Python is ridiculous and doesn't print the stderr that is in the error object I add it at line 90. The error is:
```
subprocess.CalledProcessError: Command '['nix', 'store', 'prefetch-file', '--json', '--unpack', '--hash-type', 'sha256', '--refresh', '--extra-experimental-features', 'nix-command', 'https://packages.typst.org/preview/abbr-0.3.0.tar.gz']' returned non-zero exit status 1.
stderr:
error: cannot open connection to remote store 'daemon': error: read failed: Connection reset by peer
```
Though notably if I run the same cli command in my terminal, it runs fine:
```fish
> nix store prefetch-file --json --unpack --hash-type sha256 --refresh --extra-experimental-features nix-command https://packages.typst.org/preview/amatl-0.1.0.tar.gz
{"hash":"sha256-Ol7edmh704NTrwHeLPb0Gpdob6BDzIQLSQ7sVOfQvjk=","storePath":"/nix/store/5likjha0x6085h6gqhpjkm4svl6fgxqi-amatl-0.1.0.tar.gz"}
```

This error occured after metadata was generated. I am using Lix, so that may make a difference?
