From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add lifx component dependencies
Date: Wed, 13 Feb 2019 20:38:09 +0000
Message-ID: <55658.c463359386@nixpkgs.nixlore.dev>
In-Reply-To: <55658@nixpkgs.nixlore.dev>
References: <55658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55658#issuecomment-463359386
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From https://github.com/frawau/aiolifx:
> > > aiolifx is a **Python 3**/asyncio library to control Lifx LED lightbulbs over your LAN.
> 
> How do I transcribe this in the nix package manager ?

`disabled = !isPy3k`

> Also, I included only `aiolifx_effects` (or `aiolifx-effects`) in the component dependencies, because `aiolifx` is a dependency, but the `lifx` components also uses the `aiolifx` directly (i.e. there are `import aiolifx` statements) so in a way it also has a direct dependency.
> 
> Should I add `aiolifx` in the component dependencies as well ?

Please read the first two lines of `component-packages.nix`. You need to run `parse-requirements.py`.
