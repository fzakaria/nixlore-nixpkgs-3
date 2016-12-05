From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make `overridePackages` extend rather than replace existing overrides
Date: Mon, 05 Dec 2016 08:27:41 +0000
Message-ID: <19496.c264793757@nixpkgs.nixlore.dev>
In-Reply-To: <19496@nixpkgs.nixlore.dev>
References: <19496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19496#issuecomment-264793757
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the manual I saw the following has to be used.
```
let
  x= import <nixpkgs> { };
  newpkgs = x.overridePackages ( self: super: {
  } );
in newpkgs.inkscape
```
What I wrote in my previous comment used to work but not anymore. Maybe its worth sending out an e-mail.
