From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant doesn't build on unstable
Date: Tue, 12 Feb 2019 08:53:10 +0000
Message-ID: <55527.c462672523@nixpkgs.nixlore.dev>
In-Reply-To: <55527@nixpkgs.nixlore.dev>
References: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527#issuecomment-462672523
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried the last version you suggested and it worked  !

I'm glad I was able to help.

> It is difficult to find up-to-date information regarding python and nix because there has been a lot of evolutions (.override, overlays...).

Your previous usage of `packageOverrides` was almost correct. You would have had to add `home-assistant.override { python3 = python; }` to make it perfect. However, that would not have worked because of https://github.com/NixOS/nixpkgs/issues/44426. That's why I added the `home-assistant`-specific `packageOverrides` argument in https://github.com/NixOS/nixpkgs/commit/33be3c463022748449c46e4027d23ceb3d74671c#diff-7ce5df58d1f5c8bb8215b0f75c81b8a0R9. It won't work for other packages.

> Should I try to submit a PR to add those package to the `lifx` component dependencies and nixpkgs ?

I'd warmly welcome such a PR :)
