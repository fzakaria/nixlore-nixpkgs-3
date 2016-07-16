From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation of profiles inconsistent with implementation
Date: Sat, 16 Jul 2016 19:06:17 +0000
Message-ID: <17017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17017
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below is a valid profile:

```
file ~/.nix-profile                                                          
/home/x/.nix-profile: symbolic link to `/nix/var/nix/profiles/x/default'
```

```
nix-env --switch-profile /nix/var/nix/profiles/x
```

This, however is _not_ a valid profile (in the sense that there are no files there). 

https://nixos.org/nix/manual/ claims in chapter 9 that /nix/var/nix/profiles/x should be a valid profile. 

I never created `/nix/var/nix/profiles/x/default` manually or if I did I followed the manual.

Whether or not the documentation is wrong or the implementation is wrong is not up to me.  

I would like to see one of the two fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17017
