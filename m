From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [darwin] Security fixes
Date: Thu, 12 Apr 2018 19:20:19 +0000
Message-ID: <38865.c380916205@nixpkgs.nixlore.dev>
In-Reply-To: <38865@nixpkgs.nixlore.dev>
References: <38865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38865#issuecomment-380916205
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things are happening with xcbuild:

1. Don't pass NIX_* flags directly to xcbuild. They are already handled by the CC wrapper.
2. Set SYMROOT and OBJROOT directly so we don't have to guess what the "hash" will be.

Not sure of all of the things this could break- so probably don't backport any of them (although I don't think dtrace stuff would work without the xcbuild changes).
