From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce plugins aren't found on reboot
Date: Thu, 13 Jul 2017 19:10:38 +0000
Message-ID: <27339.c315174098@nixpkgs.nixlore.dev>
In-Reply-To: <27339@nixpkgs.nixlore.dev>
References: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339#issuecomment-315174098
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the sequence of events:
1. Add package to `systemPackages`
2. `nixos-rebuild switch`
3. Plugins seem to be there, add to panel.
4. Reboot.
5. Plugins (apparently) missing. Panel lacks plugin items, they don't appear to be added.
6. `nixos-rebuild switch`
7. Plugins seem to be there, can add to panel again.

This seems to be pretty reproducible, so I'm quite confused as to what's going on. Perhaps something to do with the order in which systemd starts things on boot? The `switch` might force some things to be reloaded.
