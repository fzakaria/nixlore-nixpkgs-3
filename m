From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Sun, 27 Aug 2017 19:05:17 +0000
Message-ID: <28599.c325217719@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325217719
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess what I mean to say is I'm not seeing anything changing when I add

```
fonts.fonts = [pkgs.xorg.libXfont ];
```

to `nixos/modules/services/x11/window-managers/notion.nix`

```
john@n1 ~/p/nixpkgs (local)> nano nixos/modules/services/x11/window-managers/notion.nix
# added font section
john@n1 ~/p/nixpkgs (local)> nix-env -f . -i notion
replacing old ‘notion’
installing ‘notion’
```

I also ran xfontsel in the Xephyr window while notion was running. It says it cannot find the font. When I run it from my normal desktop xfontsel can find it. Maybe there are settings that need to be passed into Xephyr?
