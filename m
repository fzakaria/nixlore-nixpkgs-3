From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sat, 02 May 2020 17:51:03 +0000
Message-ID: <72715.c622990515@nixpkgs.nixlore.dev>
In-Reply-To: <72715@nixpkgs.nixlore.dev>
References: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715#issuecomment-622990515
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jtojnar .

Last week I started playing with Mobile NixOS on my PinePhone. I managed to build latest kernel 5.6 (PR is coming) and run gnome. I'd want to run Phosh and I've been trying for almost a week to build latest version. I used your PR as a base and after some changes and hacks, I have something that builds successfully but fails on runtime. I'm stuck with these errors:

```
[jordi@nixos:~] startphosh
libEGL warning: DRI2: failed to authenticate

(phoc:1101): phoc-wlroots-CRITICAL **: 18:48:33.329: [xwaylad/sockets.c:63] Failed to bind socker @/tmp/.X11-unix/X0: Address already in use

(phoc:1101): GLib-GIO-ERROR **: 18.48.33.360: Settings schema 'sm.puri.phoc' is not installed
```

I tried setting the path to `sm.puri.phoc` manually on `XDG_DATA_DIRS` but doesn't work. [Here](https://github.com/NixOS/nixpkgs/files/4568437/config.zip) is the `configuration.nix` and the derivations I'm using to test it. Could you take a look please? 

Thank you in advance!
