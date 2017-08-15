From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs error (infinite recursion) with libressl override
Date: Tue, 15 Aug 2017 17:32:08 +0000
Message-ID: <28302.c322534112@nixpkgs.nixlore.dev>
In-Reply-To: <28302@nixpkgs.nixlore.dev>
References: <28302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28302#issuecomment-322534112
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done this via overlay locally & have something like
```
libressl.override { fetchurl = fetchurlBoot; }
```
to avoid a cycle between `fetchurl` & libssl. The trace you posted make my eyes glaze over so not sure if that's what you're seeing but that'd be my initial guess.
