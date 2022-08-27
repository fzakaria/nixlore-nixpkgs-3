From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prebuilt lxc/lxd images of nixos?
Date: Sat, 27 Aug 2022 21:03:36 +0000
Message-ID: <43781.c1229266725@nixpkgs.nixlore.dev>
In-Reply-To: <43781@nixpkgs.nixlore.dev>
References: <43781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43781#issuecomment-1229266725
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work without `security.nesting: true`: 
```
lxc profile show nixos
```
```
config:
  raw.lxc: |-
    lxc.init.cmd = /sbin/init
    lxc.mount.entry = proc mnt/proc proc create=dir 0 0
    lxc.apparmor.profile = unconfined
```
