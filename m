From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: use wrapQtAppsHook for the client
Date: Fri, 30 Aug 2019 05:02:14 +0000
Message-ID: <66550.c526456249@nixpkgs.nixlore.dev>
In-Reply-To: <66550@nixpkgs.nixlore.dev>
References: <66550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66550#issuecomment-526456249
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't that mean `quasselCore` will end up pulling in extra runtime dependencies...?

I guess it's possible, then switching which `mkDerivation` to use on whether it needs Qt is probably the better option in that case. I just [pushed that change](https://github.com/NixOS/nixpkgs/compare/e302d7a1ac5594c2d8d4f457d77260bf0cfaf70c..901984ca88b05cdc645e2236212cd503cc9f3b99). The core does start when using `stdenv.mkDerivation` (as expected). In my case everything else was a no-op compared to the state before the change.
