From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual fails to build due to a few Relax-NG validity error
Date: Sat, 30 Apr 2016 13:26:58 +0000
Message-ID: <15102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15102
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
 19 27.4M   19 5471k    0     0   391k      0  0:01:11  0:00:13  0:00:58  583kbuilding path(s) ‘/nix/store/h3ixmkdvdgyv3m450xs9kzi8r9fk79rl-nixos-manpages’
 19 27.4M   19 5487k    0     0   350k      0  0:01:19  0:00:15  0:01:04  394kbuilding path(s) ‘/nix/store/flmad44z4iik4p4hv3wk2pnsxxxb3mhz-nixos-manual’
 34 42.1M   34 14.7M    0     0   757k      0  0:00:57  0:00:19  0:00:38 1033kmanual.xml:9: element partintro: Relax-NG validity error : Did not expect element partintro there
manual.xml:9: element para: Relax-NG validity error : Did not expect element para there
manual.xml:5: element section: Relax-NG validity error : Did not expect element section there
manual.xml:5: element section: Relax-NG validity error : Element chapter has extra content: section
manual.xml:5: element part: Relax-NG validity error : Element part failed to validate content
manual.xml fails to validate
 37 42.1M   37 15.6M    0     0   763k      0  0:00:56  0:00:20  0:00:36  934kbuilder for ‘/nix/store/2dh58c0lp13piishf361a9vcfaj3qq62-nixos-manual.drv’ failed with exit code 3
killing process 26878
```

I can't figure out which are the problematic lines! 5 and 9 do not seem to be any valid lines considering the error descriptions, or they're the lines in the expanded output(??) - I don't get it.

I hope it wasn't something I did here: https://github.com/NixOS/nixpkgs/pull/15086/files
### Steps to reproduce
1. Using this configuration.nix https://github.com/NotaseCretagen/nixosian/blob/ee3c9a277abecae36bc531129725d086d8bbb9cb/configuration.nix
2. cd /etc/nixos/nixpkgs/
3. sudo git pull
   (this was last: cf34a7be4a513eb3f99c9474df9d7b16b43b486a )
4. time sudo -i nixos-rebuild switch --fallback
## Technical details
- System: 16.09.git.32b7b00M (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.cf34a7b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15102
