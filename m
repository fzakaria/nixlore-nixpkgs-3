From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Wed, 15 Nov 2017 18:17:57 +0000
Message-ID: <24288.c344681430@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-344681430
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk in your 5 you have:

```
$(cat "${cfg.passwordFile}")
```

if cfg.passwordFile type is set to `types.path` and someone specifies a path instead of string, it would still get pulled into nix store.

I propose we create a type called `types.nonStorePath` that can be set to path or string, but the resolved value would be a string that's not in nix store.
