From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 module: refactor
Date: Thu, 17 Nov 2016 00:51:05 +0000
Message-ID: <20385.c261121217@nixpkgs.nixlore.dev>
In-Reply-To: <20385@nixpkgs.nixlore.dev>
References: <20385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-261121217
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give an example of a typical configuration after this change?

It is not yet merged, but there is a PR for display managers to use this. #20271
There is no consensus at the moment for what the option name should be, but for window managers this should become something like the following.

``` nix
{
  services.xserver.windowManager.enable = [ "i3" "xmonad" ];
}
```

> I just had a look at #20384 where you do a similar thing for bspwm-unstable. With the windowManager.foo.package option being (or becoming) a »standard« option, this change makes sense to me.

The package option is quite widely used through the modules, not a lot in window managers, but awesome is using it (`services.xserver.windowManager.awesome.package`).
`hardware.pulseaudio.package`, `programs.ssh.package`, `services.mongodb.package` are a few examples of other usages.

> By the way: The Wiki page (https://nixos.org/wiki/I3_Window_Manager) seems to be outdated; is there a place where this content is going to be (or already has been) migrated?

There was a dedicated issue for this page (#13269), but it was decided that the content in that wiki page was outdated and not relevant anymore.
Depending on the documentation size, options description or the module [meta.doc](http://nixos.org/nixos/manual/index.html#sec-meta-attributes) are the best place to document a module.
