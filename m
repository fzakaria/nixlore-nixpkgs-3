From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: init at 1.0.2
Date: Sun, 07 Apr 2019 20:54:17 +0000
Message-ID: <59071.c480628775@nixpkgs.nixlore.dev>
In-Reply-To: <59071@nixpkgs.nixlore.dev>
References: <59071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59071#issuecomment-480628775
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm, that steps works here manually, let's re-eval see if master was in a bad state transiently...~~

Not sure what I did wrong, it now fails as expected, might have accidentally eval'd master :).

```
attribute 'maintainers' missing, at /Users/samuel/tmp/nixpkgs/nixpkgs-PR59071/pkgs/games/azimuth/default.nix:60:24
```

The attribute isn't missing from meta; it's that `stdenv.maintainers` isn't it. It's `stdenv.lib.maintainers`.
