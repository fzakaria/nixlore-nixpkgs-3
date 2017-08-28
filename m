From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Mon, 28 Aug 2017 00:30:45 +0000
Message-ID: <28599.c325235003@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325235003
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, @vyp 
I am certain this is an issue with the Font Path within Xephyr. In my normal display the Font Path is
```
Font Path:
  /nix/store/mlqxn009bmvdfs6nmvl1j5990b4d998f-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi,/nix/store/rsbmi2a9755rwac320y54kwskyjblxaq-font-bh-lucidatypewriter-75dpi-1.0.3/lib/X11/fonts/75dpi,/nix/store/ap7mcz50grzaaxij41qm28j64na2sdv1-font-bh-100dpi-1.0.3/lib/X11/fonts/100dpi,/nix/store/d725g55xv9sm7c209c1w09ddnlvkvmaj-font-misc-misc-1.1.2/lib/X11/fonts/misc,/nix/store/xr71cqnlkybakc0pqlcy5d809rw83fnb-font-cursor-misc-1.0.3/lib/X11/fonts/misc,/nix/store/crm91wmqqbqyyvmvjif1jz81j960vnmw-unifont-9.0.06/share/fonts,/nix/store/dad9v8c6822kkrfdrln20shqm9li7msc-terminus-font-4.40/share/fonts/terminus,/nix/store/7y5330k4dgb8fbdmr4szmpqn9p9xmv95-font-adobe-100dpi-1.0.3/lib/X11/fonts/100dpi,/nix/store/qv4y1pd98xd8wgkpaqv5rwxn2j0fd3k9-font-adobe-75dpi-1.0.3/lib/X11/fonts/75dpi,built-ins
```

Within Xephyr it is
```
Font Path:
  built-ins
```

Maybe this is not an issue with notion missing fonts but for Xephyr? I'm going to try leaving this open until I can try it in a vm or a different user on nixos.
