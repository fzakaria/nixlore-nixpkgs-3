From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Sun, 26 Aug 2018 19:35:04 +0000
Message-ID: <23078.c416064293@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-416064293
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Rebased locally to test](https://github.com/NixOS/nixpkgs/compare/master...samueldr:u/fix-tz-stat).

It breaks the `timezone-imperative` test, which works on the previous commit (current nixpkgs-unstable).

```
error: cannot coerce null to a string, at /.../nixpkgs-PR23078/nixos/modules/config/timezone.nix:12:15
(use '--show-trace' to show detailed location information)
```

This comes from the previous change where timeZone now default to `null` instead of `"UTC"`.

* * *

I have added a WIP commit I'd like reviewed; the tests pass, and it seems semantically correct, but I'm not entirely confident (but pretty sure) it implements the change while not breaking the current assumptions.

cc @wizeman @vcunat @edolstra
