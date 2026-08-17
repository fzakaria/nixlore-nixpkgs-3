From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 17 Aug 2026 02:48:40 +0000
Message-ID: <553364.c5311193955@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5311193955
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817024840.7VYuUBjHgUqJOJOM0Ylg-u5sCFRyXwLNigv5yjjYX_k@z>

I'm also not convinced about fallbacks

Currently:
- default: Omitted completely if the option has no default
- example: Omitted completely if the option has no example
- relatedPackages: Omitted completely if the option has no relatedPackages
- internal: Fallbacks to false if the option has no internal
- visible: Fallbacks to true if the option has no visible
- readOnly: Fallbacks to false if the option has no readOnly
- description: Fallbacks to null if the option has no description
- type: Fallbacks to "unspecified if the option has no type

I think they should be omitted when they are not present in the option, because that's what the option truly is

Let's imagine a `mkOption` wrapper (potentially used in other module systems)

Or maybe there should be an argument for the mkOption fallbacks to ensure they'd be shared?
And even then, maybe they should just be omitted
