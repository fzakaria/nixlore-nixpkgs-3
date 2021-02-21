From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: to-do list of potentially out-dated overrides
Date: Sun, 21 Feb 2021 15:18:38 +0000
Message-ID: <86500.c782874252@nixpkgs.nixlore.dev>
In-Reply-To: <86500@nixpkgs.nixlore.dev>
References: <86500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86500#issuecomment-782874252
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like idris 1.3.3 is broken and needs an older version of megaparsec.

The issue referenced above: https://github.com/idris-lang/Idris-dev/issues/4826 is closed as "won't fix".

This override was removed in https://github.com/NixOS/nixpkgs/commit/4b2b6ce65e3894391ee6a42b40fe5b6016f1592f. I believe this broke the package.

Idris is failing to build with the message:
```
  Setup: Encountered missing or private dependencies:
  aeson >=0.6 && <1.5, haskeline ==0.7.*, megaparsec >=7.0.4 && <9
```
I tried fixing this package (https://github.com/Jake-Gillberg/nixpkgs/commit/5c63f2499e45bd6e8a0a8186edf6e699b5200484) by re-adding the relevant overrides, but it looks like specified megaparsec versions are not found.

I'd be happy to test and submit a working pull request if I could get some guidance on how to meet the listed megaparsec version.
