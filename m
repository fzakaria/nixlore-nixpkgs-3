From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: bugfix: add markdown to inputs
Date: Sun, 03 Nov 2019 17:49:08 +0000
Message-ID: <72726.c549161515@nixpkgs.nixlore.dev>
In-Reply-To: <72726@nixpkgs.nixlore.dev>
References: <72726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72726#issuecomment-549161515
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this needs a backport on 19.09.
> 
> One could run the executable off of that channel like
> 
> ```
> nix run -f channel:nixos-19.09 calibre -c calibre
> ```
> 
> and see if markdown things are working.

@worldofpeace a backport to 19.09 is needed.

this fails:
```
nix run -f channel:nixos-19.09 calibre -c calibre
```

this works:
```
nix run -I ~/Projects/NixOS/ nixpkgs.calibre -c calibre
```
