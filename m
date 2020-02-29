From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sat, 29 Feb 2020 17:25:35 +0000
Message-ID: <68115.c592970630@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-592970630
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a suspicion that the tests fail due to the sandbox or something in yours / hydra's environment. @livnev could you try and play with this with `nix-build --options sandbox false -A perlPackages.GlibObjectIntrospection`? If that fails as well, I'd contact upstream in the meantime and set `doCheck = false;`, along with the `checkInputs` added.

If the tests fail only with the sandbox, perhaps @aanderse we can disable the tests only if sandbox is enabled? Something like:

```
doCheck = !stdenv.isDarwin;
```
