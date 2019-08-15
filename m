From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Thu, 15 Aug 2019 22:22:44 +0000
Message-ID: <61851.c521818307@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-521818307
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos 

> Finding the cause would require configuring a lookup-watchdog

Hmm, I tried the following, but it failed to detect a freeze:
```nix
{
  boot.crashDump.enable = true;
  services.das_watchdog.enable = true;
}
```
I waited a full minute for the freeze to be detected before giving up (i.e. manually rebooting w/ power button).

How else should I go about debugging why NixOS is freezing?
