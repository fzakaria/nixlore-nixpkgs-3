From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Thu, 10 Jan 2019 04:12:13 +0000
Message-ID: <50939.c452964788@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-452964788
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your current derivation includes go compiler in the closure. It's not a huge deal, but `buildGoPackage` has a fix for that using `removeReferencesTo`:

https://github.com/NixOS/nixpkgs/blob/b4593b462985e445024bb375166b8f4f838a08eb/pkgs/development/go-modules/generic/default.nix#L46-L48
https://github.com/NixOS/nixpkgs/blob/b4593b462985e445024bb375166b8f4f838a08eb/pkgs/development/go-modules/generic/default.nix#L219-L220
