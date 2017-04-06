From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Thu, 06 Apr 2017 19:46:46 +0000
Message-ID: <24683.c292293401@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-292293401
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lipa` was intended as a very short-term workaround.  It shouldn't really be used at all and it's not even a server.  Somehow, it has remained in the `fetchurl`, but the binary cache is supposed to be automatically used in preference, for example my log:
```
$ nix-store --realize /nix/store/j83d11699an5r07lfxvk7634rd0vnsam-texlive-20160523b-source.tar.xz.drv
these paths will be fetched (43.82 MiB download, 43.81 MiB unpacked):
  /nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz
fetching path ‘/nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz’...

*** Downloading ‘http://cache.nixos.org/nar/0hrcqnq6vccycj82h31ljr5hhpsgwmjaj2y7w01ww4yadgzsvwra.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/w0iflrjsl6ssqi4d4ml9jvnyyacwb62c-texlive-20160523b-source.tar.xz’...
```

I might try to think deeper of this (again), but I'm permanently overextended...
