From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add service: mpdscribble
Date: Fri, 05 Jun 2015 20:14:04 +0000
Message-ID: <6806.c109427483@nixpkgs.nixlore.dev>
In-Reply-To: <6806@nixpkgs.nixlore.dev>
References: <6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6806#issuecomment-109427483
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated.

Rebased onto latest master and added some more fixes. I don't have any syntax error or something anymore.

Here is my service file for my `configuration.nix`:
``` nix
{
  services.mpdscribble = {
    enable = true;
    mpdHost = "localhost";
    mpdPort = 6600;

    lastfm = {
      enable = true;
      username = "<your username>";
      passwort = "<your password md5>";
      journal  = /home/m/.mpdscribble.service.cache;
    };
  };
}
```
Unfortunately, it does not build:
```
building Nix...
building the system configuration...
warning: dumping very large path (> 256 MiB); this may run out of memory
error: file ‘/home/m/.gnupg/S.dirmngr’ has an unsupported type
(use ‘--show-trace’ to show detailed location information)
```
