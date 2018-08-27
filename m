From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Mon, 27 Aug 2018 05:53:56 +0000
Message-ID: <45662.c416121788@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416121788
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning Well I installed it by following that wiki article and puting the following in my `configuration.nix`:

```
{ config, pkgs, ... }:

with pkgs;
let
  my-python-packages = python-packages: with python-packages; [
    pygobject3
  ];
  python-with-my-packages = python3.withPackages my-python-packages;
in

{
  environment.systemPackages = with pkgs; [
    python-with-my-packages
  ];
}
```

Did I do anything wrong? Also, I get the same error using your command.
