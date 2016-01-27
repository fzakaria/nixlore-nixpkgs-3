From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails
Date: Wed, 27 Jan 2016 12:30:45 +0000
Message-ID: <12629.c175593304@nixpkgs.nixlore.dev>
In-Reply-To: <12629@nixpkgs.nixlore.dev>
References: <12629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12629#issuecomment-175593304
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found a way to rebuild the system. Added 

```
/nix/store/aibd0vvcjmi1mvvccnibpaccxkf5ls63-nixos-15.07pre67133.23257cb/nixos/nixos/modules/virtualisation/amazon-config.nix
```

to import list and run

```
_NIXOS_REBUILD_REEXEC=1 nixos-rebuild switch
```

Note, that my `${modulesPath}` refers to `/etc/nixos/x65bfds89675b1sgy6zn7k9msjbh19zc-modules`

Should I close this github issue, or this is definitely a bug?
