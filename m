From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A simple command to wrap any folder as a nix channel
Date: Fri, 04 Aug 2017 09:33:52 +0000
Message-ID: <14698.c320204555@nixpkgs.nixlore.dev>
In-Reply-To: <14698@nixpkgs.nixlore.dev>
References: <14698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14698#issuecomment-320204555
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I generate a channel-like tarball with 

```
$ nix-build nixos/release.nix -A channel --arg nixpkgs  '{ outPath = ./. ; revCount = "'$(git rev-list HEAD | wc -l)'"; shortRev = "'$(git rev-parse --short HEAD)'"; }'
...
/nix/store/hash-name/
$ sudo nix-channel --remove nixos
$ sudo nix-channel --add file:///nix/store/hash-name/tarballs/thetarball.tar.xz nixos
$ sudo nix-channel --update
```

I am quite sure this is not perfect (the tarball is unpacked then re-packed), but it gives you a hint of how it could work.

Otherwise, using hydra seems the canonical way to go.
