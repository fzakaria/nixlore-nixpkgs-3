From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meson overrides compiler, ignoring stdenv
Date: Thu, 03 Sep 2020 09:43:07 +0000
Message-ID: <58831.c686377222@nixpkgs.nixlore.dev>
In-Reply-To: <58831@nixpkgs.nixlore.dev>
References: <58831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58831#issuecomment-686377222
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the issue is gone. I experience the problem even with current unstable channel. I work around it by using an overridden meson: 
```nix
meson.overrideAttrs (attrs: { depsHostHostPropagated = [ ]; })
```
but it probably won't work for everybody.

See
https://github.com/NixOS/nixpkgs/blob/bf007a2c0a8c60c4c552c3213b4f095de928ee23/pkgs/development/tools/build-managers/meson/default.nix#L66-L68
