From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add configuration assertions
Date: Mon, 15 Apr 2019 09:08:55 +0000
Message-ID: <59517.c483171277@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517#issuecomment-483171277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When a different nixpkgs module sets e.g. envVariables, and the user wants to override the configFile, you can't do this with this change, as you don't have control over that module to unset envVariables.

Isn't it possible to use priorities like this here:

``` nix
{ lib, ... }:

{
  programs.less = {
    envVariables = lib.mkForce {};
  };
}
```

> We have many more options in NixOS already that "silently" defuse other options, but that's just how the module system works with priorities

Well it makes perfect sense *with* the concept of priorities, but this isn't used in the `less` module, right?

>  To me it's clear that such configFile options override other options, and when we put this in the option description, it's even clearer.

When I remember me while trying to learn NixOS two years ago I screwed a lot of stuff up at first due to some misunderstandings, so I have to admit that I don't understand why we should save 4 options that are potentially helpful, especially for beginners :)
