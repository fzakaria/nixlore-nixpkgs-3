From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A possible bug with setting flags for Haskell packages
Date: Sun, 05 Apr 2020 10:59:55 +0000
Message-ID: <84337.c609397923@nixpkgs.nixlore.dev>
In-Reply-To: <84337@nixpkgs.nixlore.dev>
References: <84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84337#issuecomment-609397923
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like even if I edit the Cabal file to make the flag always enabled:

```
flag dev
  description:        Turn on development settings.
  manual:             True
  default:            True
```

The build still succeeds. Maybe there is something wrong with `callCabal2nix`, maybe it ignores the flags somehow? For now I can't spend more time on this one, but that's a surprising behavior.
