From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sl: use appropriate compiler
Date: Tue, 23 Apr 2019 04:25:18 +0000
Message-ID: <60023.c485638609@nixpkgs.nixlore.dev>
In-Reply-To: <60023@nixpkgs.nixlore.dev>
References: <60023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60023#issuecomment-485638609
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for breaking it - it was fine on NixOS.

Maybe we should either add a comment or do 
```
makeFlags = [] ++ lib.optional stdenv.isDarwin "CC:=$(CC)";
```
?

This way we make it clear to the next person who comes along.
