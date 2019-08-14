From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang fails to build on macOS
Date: Wed, 14 Aug 2019 22:53:16 +0000
Message-ID: <66644.c521449366@nixpkgs.nixlore.dev>
In-Reply-To: <66644@nixpkgs.nixlore.dev>
References: <66644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66644#issuecomment-521449366
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is explicitly a problem with `erlang`. I found the following in R19.nix, R20.nix, R21.nix, and R22.nix:

```
  prePatch = ''
    substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
  '';
```

So at least it isn't a larger issue with Darwin. We should probably fix this to use `MACOSX_DEPLOYMENT_TARGET`. I'll work on a patch.
