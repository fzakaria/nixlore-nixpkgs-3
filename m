From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: structured-haskell-mode-1.0.20 fails to build
Date: Thu, 06 Aug 2015 12:13:32 +0000
Message-ID: <9092.c128344522@nixpkgs.nixlore.dev>
In-Reply-To: <9092@nixpkgs.nixlore.dev>
References: <9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9092#issuecomment-128344522
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is here:

> elisp/shm-case-split.el:27:1:Error: Cannot open load file: no such file or directory, haskell-process

Apparently, `structured-haskell-mode` now depends on the Emacs package `haskell-mode`, but that dependency isn't declared anywhere, so the build input is missing.
