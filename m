From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: APL keyboard layout not accessible
Date: Mon, 06 Apr 2020 17:11:42 +0000
Message-ID: <82763.c609922240@nixpkgs.nixlore.dev>
In-Reply-To: <82763@nixpkgs.nixlore.dev>
References: <82763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82763#issuecomment-609922240
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Learned something new:
```
services.xserver.layout = "us,apl";
services.xserver.xkbOptions = "grp:swtich";
services.xserver.xkbVariant = ". dyalog";
```
won't build at all, with:
```
building '/nix/store/8invs2q7lcd7ikl9qdj8db9m555ipibv-linux-5.4.24-modules.drv'...
The XKB keyboard definition failed to compile:
    apl:484:13: syntax error
    Couldn't process include statement for 'apl(dyalog)'
    Abandoning symbols file "(unnamed)"
    Failed to compile xkb_symbols
    Failed to compile keymap
/nix/store/pw4nx7rsjrpllss2zzcgm6763jf1ny65-ckbcomp-1.193/bin/ckbcomp: instead of "hidden"dyalog_codes"{key<BKSP>{[Uf850,Uf855]};key<" in apl expected string.
copying 29 paths...
copying path '/nix/store/difa7ky29gwr8ygr39iqnipns2gnacx5-nixos-icons-2017-03-16' to 'ssh://goldwater'...
builder for '/nix/store/4i53vhn66zpkdr3kr314yd3ffj8w1a3d-xkb-console-keymap.drv' failed with exit code 255
builder for '/nix/store/aid6p7mm5kn3fsb26php5bi6vkfiyd4j-xkb-validated.drv' failed with exit code 1
```
