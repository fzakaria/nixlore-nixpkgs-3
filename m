From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 15:39:00 +0000
Message-ID: <23442.c283986681@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-283986681
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried this again.  I reinstalled `nixos.vimHugeX` as both user and root, and removed it from user account:
```
§ nix-env -qaPs vim_configurable
-PS  nixos.vimHugeX  vim_configurable-7.4.2367
---  nixos.vimNox    vim_configurable-7.4.2367
```
However,  `gvim` starts just fine (except for the dead keys).
```
§ which gvim
/nix/var/nix/profiles/default/bin/gvim
```
I bet that if i remove it from the root profile, it will not start any more.

P.S. Just in case:
```
§ readlink .nix-profile
/nix/var/nix/profiles/per-user/alexey/profile
```
