From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: compiling with ghcjsHEAD produces huge amount of files.
Date: Tue, 09 May 2017 13:00:43 +0000
Message-ID: <25595.c300155044@nixpkgs.nixlore.dev>
In-Reply-To: <25595@nixpkgs.nixlore.dev>
References: <25595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25595#issuecomment-300155044
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect points to 4b77d425aa5970f39f0637894075d2df8c1575c8 as the commit where all those `*-ghcjs-*-with-packages` folders started appearing. With that reverted:

```
$ df -hi
Filesystem                  Inodes  IUsed   IFree IUse% Mounted on
/dev/mapper/vg-nixos--root 3276800 281748 2995052    9% /
$ nix-build ...
$ df -i
Filesystem                  Inodes  IUsed   IFree IUse% Mounted on
/dev/mapper/vg-nixos--root 3276800 351779 2925021   11% /
$ find /nix/store -maxdepth 1 -name "*-ghcjs-0.2.020170323-*" -type d | wc -l
0
```

Ping @3noch author of the commit - any ideas what's going on here? Any way to avoid those multiple folders being created while keeping your changes? Or are those folders required and this is by design?
