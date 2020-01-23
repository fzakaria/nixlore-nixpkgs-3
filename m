From: "rand-net" <rand-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pass Extensions not working(pass-import, pass-update, pass-tomb ...)
Date: Thu, 23 Jan 2020 11:11:40 +0000
Message-ID: <78353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78353
X-GitHub-Login: rand-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
$ pass import
Error: import is not in the password store.

**To Reproduce**
Steps to reproduce the behavior:
1. Install pass globally through configuration.nix
```
  environment.systemPackages = with pkgs; [
    ### Pass
    pass
    passExtensions.pass-audit
    passExtensions.pass-genphrase
    passExtensions.pass-import
    passExtensions.pass-otp
    passExtensions.pass-tomb
    passExtensions.pass-update
    (pass.withExtensions (ext: with ext; [ pass-audit pass-otp pass-import pass-genphrase pass-update pass-tomb]))
  ];
```



**Expected behavior**
Pass import and other extensions working without error.
```
pass import keepassxml keepass.xml
(*) Importing passwords from keepass
 .  File: keepass.xml
 .  Number of password imported: 6
 .  Passwords imported:
       Social/mastodon.social
       Social/twitter.com
      
```

**Additional context**
Other pass extensions are also not working

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.96, NixOS, 19.09.1155.bae4d7daa01 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(quark): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/home/sathish/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78353
