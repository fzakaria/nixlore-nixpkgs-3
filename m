From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Wed, 18 Jul 2018 15:15:27 +0000
Message-ID: <43735.r138303050@nixpkgs.nixlore.dev>
In-Reply-To: <43735@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#pullrequestreview-138303050
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice! Maybe in the future some more logic should be implemented to handle multiple packages/ipkgs per source, I'm not 100% sure how it's all supposed to work just yet (and test ipkgs for that matter, I think there's a new `tests = ` attribute in ipkg files which replaces test.ipkg's)

Some idris packages currently use `rm something.ipkg` in the `postUnpack` phase to not build certain ipkgs, can you adjust those to use `ipkgName` instead?
