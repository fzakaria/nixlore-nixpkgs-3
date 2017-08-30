From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: provide plugins for 0.10
Date: Wed, 30 Aug 2017 22:37:47 +0000
Message-ID: <28729.c326138713@nixpkgs.nixlore.dev>
In-Reply-To: <28729@nixpkgs.nixlore.dev>
References: <28729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28729#issuecomment-326138713
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I now have AWS, Google, Azure, and K8s plugins, and I've got a not-beautiful-but-not-awful solution to the override question. You can now write this monstrosity and have it work:

```
$ nix-build -E "with import ./. {}; (((terraform_0_10.withPlugins (p: [ p.aws ])).withPlugins (p: [ p.azurerm p.google ])).overrideAttrs (orig: { name = orig.name + \"foo\"; })).withPlugins (p: [ p.kubernetes ])"
```

I'm going to merge this but I welcome improvements, new plugins, or suggestions on how to do the override crap more nicely.
