From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Mon, 17 Dec 2018 16:05:13 +0000
Message-ID: <52379.c447898430@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-447898430
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


There's still one very serious problem to overcome.
Sorry for not mentioning it earlier, I've just come to realize its full scope:
`pkgs.tesseract.overrideAttrs` is not backwards-compatible, because the overridden attrs are not passed on to the underlying no-languages tesseract drv.

Supporting the old `overrideAttrs` functionality, while still providing a way to build custom lang tesseract drvs without full recompilation is possible, but very obscure and hacky:
It would involve storing the attrs of `tesseractWithoutData` in its build output via `__structuredAttrs`. The `tesseractWithData` builder could then compare these attrs to its own `__structuredAttrs` and start a compilation (instead of a copy) when attrs differ. If you're interested, I could expand on that.

Currently, I can see only one simple solution to deploy our new features:
Add a new arg (like `withLanguages`) to the tesseract package function.

This stuff will be easy when nixpkgs uses nix-native modules and all `override*` mechanisms are unified, till then it's all rather unsatisfying.
