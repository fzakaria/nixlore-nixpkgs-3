From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Mon, 04 Jun 2018 17:38:49 +0000
Message-ID: <41401.c394437744@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-394437744
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look at #39392, thanks.

It seems like an oversight to have to construct a failing build in order to get at the hashes. And, as I found out in my recent PRs, if you've already downloaded patches with `fetchurl`, `fetchpatch` will find those and not even check the hashes you give it, making it very easy to PR incorrect hashes.

Would it be possible to make a `fetchpatch` equivalent of `nix-prefetch-url`? Or, since it doesn't exist already, nobody must want it very much. Am I missing something?
