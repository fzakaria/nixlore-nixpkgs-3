From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "failed to remove /lib /lib64" when rebuild
Date: Fri, 07 Feb 2020 12:59:05 +0000
Message-ID: <79439.c583379012@nixpkgs.nixlore.dev>
In-Reply-To: <79439@nixpkgs.nixlore.dev>
References: <79439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79439#issuecomment-583379012
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed this recently and it's reproducible even on no-op rebuilds:
```
[root@nixos-unstable:~]# nixos-rebuild switch 
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
rmdir: failed to remove '/lib': No such file or directory
rmdir: failed to remove '/lib64': No such file or directory
reloading user units for michael...
setting up tmpfiles
```

I had a look though Nixpkgs and it seems to be fixed/reverted already: 26aba55951a09340959b68330875904ac43a3a31 I.e. it shouldn't be there on the next update.

Other relevant commits:
- 5495cb91eb7c3fe1d93be2ea08f75fdd7c907036
- 45db499d2de2235388212a911b8344b58ddfda36
- af665d822a166ae62547c1c310207f11acaded17

Relevant PR: https://github.com/NixOS/nixpkgs/pull/69057

Edit: And since it's not obvious from the linked commit alone. This change resulted in the following activation snipped in `/run/current-system/activate` (when the option is disabled):
```
#### Activation script snippet ld-linux:
_localstatus=0
rm -f /lib/ld-linux.so.2
rmdir $(dirname /lib/ld-linux.so.2) || true
rm -f /lib64/ld-linux-x86-64.so.2
rmdir $(dirname /lib64/ld-linux-x86-64.so.2) || true
```

We can close this issue if the next update does indeed complete without this error.
