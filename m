From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Tue, 26 May 2015 21:30:39 +0000
Message-ID: <7835.c105670492@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-105670492
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `importArgs` seems pretty ugly to me. I mean, it requires the user to duplicate a function argument that Nix already knows about:

```
{ config, hydraPath, ... }:
{
  importArgs = [ "hydraPath" ];
}
```

Here `hydraPath` already appears in the function header, so it _should_ be unnecessary to repeat it.

BTW, why do we need `modulesPath` back?
