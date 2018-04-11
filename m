From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pwsafe stopped working
Date: Wed, 11 Apr 2018 06:17:34 +0000
Message-ID: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pwsafe` stopped working.

### Steps to reproduce

Run `pwsafe`, select password file and enter the safe combination, hit "OK". Observe that no window is visible now and in fact the application is no longer run.

Details from console:

```
[mark@nixos:~]$ pwsafe
pwsafe:[11449]: PWSprefs - using  config file: /home/mark//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[11449]: Couldn't load default language catalog for Chinese
pwsafe:[11449]: Couldn't load default language catalog for Danish
pwsafe:[11449]: Couldn't load default language catalog for Dutch
pwsafe:[11449]: Couldn't load default language catalog for French
pwsafe:[11449]: Couldn't load default language catalog for German
pwsafe:[11449]: Couldn't load default language catalog for Italian
pwsafe:[11449]: Couldn't load default language catalog for Korean
pwsafe:[11449]: Couldn't load default language catalog for Polish
pwsafe:[11449]: Couldn't load default language catalog for Russian
pwsafe:[11449]: Couldn't load default language catalog for Spanish
pwsafe:[11449]: Couldn't load default language catalog for Swedish
pwsafe:[11449]: Selected language: menu id= 10245
free(): invalid next size (fast)
Aborted
```

Another variation:

```
[mark@nixos:~]$ pwsafe
pwsafe:[11006]: PWSprefs - using  config file: /home/mark//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[11006]: Couldn't load default language catalog for Chinese
pwsafe:[11006]: Couldn't load default language catalog for Danish
pwsafe:[11006]: Couldn't load default language catalog for Dutch
pwsafe:[11006]: Couldn't load default language catalog for French                                                     
pwsafe:[11006]: Couldn't load default language catalog for German                                                     
pwsafe:[11006]: Couldn't load default language catalog for Italian                                                    
pwsafe:[11006]: Couldn't load default language catalog for Korean                                                     
pwsafe:[11006]: Couldn't load default language catalog for Polish                                                     
pwsafe:[11006]: Couldn't load default language catalog for Russian
pwsafe:[11006]: Couldn't load default language catalog for Spanish
pwsafe:[11006]: Couldn't load default language catalog for Swedish
pwsafe:[11006]: Selected language: menu id= 10245
pwsafe: malloc.c:4023: _int_malloc: Assertion `(unsigned long) (size) >= (unsigned long) (nb)' failed.
Aborted
```

Also like this:

```
[mark@nixos:~]$ pwsafe
pwsafe:[10927]: PWSprefs - using existing config file: /home/mark//.pwsafe/pwsafe.cfg [R/W]
pwsafe:[10927]: Couldn't load default language catalog for Chinese
pwsafe:[10927]: Couldn't load default language catalog for Danish
pwsafe:[10927]: Couldn't load default language catalog for Dutch
pwsafe:[10927]: Couldn't load default language catalog for French
pwsafe:[10927]: Couldn't load default language catalog for German
pwsafe:[10927]: Couldn't load default language catalog for Italian
pwsafe:[10927]: Couldn't load default language catalog for Korean
pwsafe:[10927]: Couldn't load default language catalog for Polish
pwsafe:[10927]: Couldn't load default language catalog for Russian
pwsafe:[10927]: Couldn't load default language catalog for Spanish
pwsafe:[10927]: Couldn't load default language catalog for Swedish
pwsafe:[10927]: Selected language: menu id= 10245
corrupted size vs. prev_size
Aborted
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133640.ea145b68a01 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(mark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38727
