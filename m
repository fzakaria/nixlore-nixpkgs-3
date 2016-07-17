From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Sun, 17 Jul 2016 12:15:43 +0000
Message-ID: <16978.c233179244@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-233179244
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this line when switching (and then fonts look ugly):

```
Warning: something's wrong at /nix/store/1hzvalfcpsrymaclgf1szqbsfrxvps4j-setup-etc.pl line 81.
```

Where 81 line is https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/etc/setup-etc.pl#L81.

Next fixes the fonts:

``` bash
sudo rm /etc/fonts*
sudo nixos-rebuild switch
```
