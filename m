From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs error (infinite recursion) with libressl override
Date: Fri, 13 Apr 2018 00:20:29 +0000
Message-ID: <28302.c380982968@nixpkgs.nixlore.dev>
In-Reply-To: <28302@nixpkgs.nixlore.dev>
References: <28302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28302#issuecomment-380982968
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh! I failed to appreciate the difference between my:
```
packageOverrides = pkgs: rec { ... };
```
and your:
```
packageOverrides = pkgs: let self = { ... }; in self;
```
Actually doing it the way you've suggested appears to  work... 8 months later... Many thanks!
