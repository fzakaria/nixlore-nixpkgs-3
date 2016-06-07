From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5: keyboard layout switcher broken
Date: Tue, 07 Jun 2016 15:52:09 +0000
Message-ID: <16040.c224325033@nixpkgs.nixlore.dev>
In-Reply-To: <16040@nixpkgs.nixlore.dev>
References: <16040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16040#issuecomment-224325033
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking this down! 

You can quickly unpack the source with

```
$ nix-shell -A kde5.plasma-workspace --run unpackPhase
```

and `grep` through it for `iso-codes`. It's possible it needs to be patched in more than one place.
