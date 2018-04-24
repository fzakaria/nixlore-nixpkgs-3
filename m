From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clementine is badly broken
Date: Tue, 24 Apr 2018 16:50:37 +0000
Message-ID: <39409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39409
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I did `sudo nix-channel --update nixos` and then `sudo nixos-rebuild switch` and `clementine` appears to be broken now. 

### Steps to reproduce

First, here is some info that allows to track derivation that I have on my system:

```
[mark@nixos:~]$ ls -l $(which clementine)
lrwxrwxrwx 1 root root 80 Jan  1  1970 /etc/profiles/per-user/mark/bin/clementine -> /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1/bin/clementine
```

Then you launch `clementine` and play a FLAC file (I don't have music in other formats). It crashes. Using console I see the following:

```
[mark@nixos:~]$ clementine
23:14:23.875 WARN  unknown                          libpng warning: iCCP: known incorrect sRGB profile 
23:14:23.986 WARN  unknown                          QPainter::begin: Paint device returned engine == 0, type: 2 
23:14:24.645 ERROR unknown                          JSonScanner::yylex - error while reading from io device  
23:14:24.645 ERROR unknown                          json_parser - syntax error found,  forcing abort, Line 1 Column 1  

(clementine:15224): GStreamer-CRITICAL **: 23:14:36.332: gst_object_unref: assertion 'object != NULL' failed
Segmentation fault
[mark@nixos:~]$ echo $?
139
```

I certainly was able to enjoy music before without witnessing this issue.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.33, NixOS, 18.09pre135256.6c064e6b1f3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre135256.6c064e6b1f3"`
 - channels(mark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39409
