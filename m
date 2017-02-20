From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix overlays do not work as documented in nixpkgs manual
Date: Mon, 20 Feb 2017 17:32:37 +0000
Message-ID: <23016.c281139243@nixpkgs.nixlore.dev>
In-Reply-To: <23016@nixpkgs.nixlore.dev>
References: <23016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23016#issuecomment-281139243
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even more weird, it works sometimes (see comments):
```
let
  ov = self: super: {
    hello2 = super.hello; # does not work
    hello3 = super.python; # works?
  };
  pkgs = import <nixpkgs> {};
in import pkgs.path { overlays = [ov]; }
```
