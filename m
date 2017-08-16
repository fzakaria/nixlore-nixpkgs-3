From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript fails to install because of missing dependencies on nixos-unstable
Date: Wed, 16 Aug 2017 15:42:11 +0000
Message-ID: <28296.c322813126@nixpkgs.nixlore.dev>
In-Reply-To: <28296@nixpkgs.nixlore.dev>
References: <28296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28296#issuecomment-322813126
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh! i didn't know about `doJailbreak`... looks like you can just write

```nix
{
  packageOverrides = super: let self = super.pkgs; in with self; rec {

    purescript = super.haskell.lib.doJailbreak super.purescript;

    # ....
```

above.
