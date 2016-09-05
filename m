From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix dependencies on OSX
Date: Mon, 05 Sep 2016 17:05:51 +0000
Message-ID: <18278.c244787274@nixpkgs.nixlore.dev>
In-Reply-To: <18278@nixpkgs.nixlore.dev>
References: <18278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18278#issuecomment-244787274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I get it right that the GUI won't run on Darwin ATM? What about this for now?

``` nix
let # to fix highlighting
  platforms = with stdenv.lib.platforms; if withGTK then linux else darwin;
```
