From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mismatch between /etc/systemd/user and /run/current-system/sw/lib/systemd/user
Date: Tue, 26 Jun 2018 09:57:20 +0000
Message-ID: <19110.c400251465@nixpkgs.nixlore.dev>
In-Reply-To: <19110@nixpkgs.nixlore.dev>
References: <19110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19110#issuecomment-400251465
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage = invest some time trying to solve the issue, not simply spam the issues with a ping!)
I think I provided all information in the initial post to check whether this has changed:

> `/run/current-system/sw/lib/systemd/user` [..] is not used by systemd (reference):
> https://github.com/NixOS/systemd/blob/nixos-v238/src/core/systemd.pc.in#L19
```
systemduserunitpath=${systemduserconfdir}:/etc/systemd/user:/etc/systemd-mutable/user:/nix/var/nix/profiles/default/lib/systemd/system:/run/systemd/user:${systemduserunitdir}
```
**No change.**

> We shouldn't link /lib/systemd/user (the responsible line even has a todo attached):
https://github.com/NixOS/nixpkgs/blob/18.03/nixos/modules/config/system-path.nix#L103-125 :
```
environment.pathsToLink = 
  [ ...
    "/lib" # FIXME: remove and update debug-info.nix
  ...]
```
**No change.**

> The unit file appears in /run/current-system/sw/lib/systemd/user:
```
$ readlink /run/current-system/sw/lib/systemd/user                                        
/nix/store/...-pulseaudio-11.1/lib/systemd/user
```
**No change**

Feel free to close as `won't fix`, I'm not investing time without prior feedback.
