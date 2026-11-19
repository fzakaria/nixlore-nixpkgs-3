From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Thu, 19 Nov 2026 22:24:51 +0000
Message-ID: <574920.c7023914503@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7023914503
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119222451.ALYx-Lfju3Q1vs3Hk8LejwJeyEd4HhwwblUt5iN36vU@z>

It seems to work so far. I deployed it and the config still works with all secrets. Themes can now also be added.

One thing I do not understand however is the `path` type, which I wanted to use for all the `*File` options (I don’t know, why i used `str` until now). Setting one of these options like this in the test is giving me a `stack overflow; max-call-depth exceeded` error. Wrapping it in a `toString` makes it work. Is this because the file is in the nix store?

```nix
pluginSigningKeyFile = pkgs.writeText "plugin-signing-key" ''
  A key
'';
```
