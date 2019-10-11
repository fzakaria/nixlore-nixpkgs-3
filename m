From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 21:38:52 +0000
Message-ID: <70357.c541232958@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541232958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not even need to change configuration. Just running `sudo nixos-rebuild switch -I nixos-config=/etc/nixos/configuration.nix -I nixpkgs=$PWD` triggers the failure:

```
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for jtojnar...
setting up tmpfiles
/nix/store/qlppcdbnq58dvv30kpw5g7wam4h7bqdh-nixos-rebuild/bin/nixos-rebuild: line 242:  5231 Hangup                  "$@"
```

The last line is cleanup not getting run due to the abrupt hanging.
