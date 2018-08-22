From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Wed, 22 Aug 2018 20:36:20 +0000
Message-ID: <44698.c415170900@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-415170900
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned that list isn't exhaustive? It doesn't include `MediaToolbox` that it's complaining about now. And `MediaToolbox` is only used via `QTKit` which isn't a transitive framework of any of those listed in the link above.

Also, another question, it looks like `MediaToolbox` includes `CoreMedia`? Should I remove the `CoreMedia` when adding `MediaToolbox` or is that not how this works?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk/frameworks.nix#L77

For now I'm going to just add everything from the linked file (except `CoreFoundation` due to the warning in `frameworks.nix`), and `MediaToolbox` and will push. Unless someone tells me otherwise...
