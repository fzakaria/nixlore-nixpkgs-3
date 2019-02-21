From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 08:03:35 +0000
Message-ID: <55958.c465900563@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-465900563
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just noticed now that I have forgotten `autoExtraComponents = true;` in my config...

That's the default. No need to include it.

After all, I was able to reproduce your error by building NixOS from the stable channel. My bad. It's caused by the following line:
https://github.com/NixOS/nixpkgs/blob/1b621b83f027be20f1473469ba2e17f86bda9f9d/nixos/modules/services/misc/home-assistant.nix#L13
which will use the `availableComponents` from the stable package.
However, if I set `availableComponents = cfg.package.availableComponents;` I get `error: stack overflow (possible infinite recursion)` which I still have to investigate.
