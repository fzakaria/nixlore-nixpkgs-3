From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Sat, 26 Jan 2019 19:21:19 +0000
Message-ID: <51079.c457857819@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-457857819
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've tested this both ways: comparing `pname`, and comparing `overrideCabal x (_: { src = null; })`, and both work fine. @peti do you have an opinion on which way we should go? The former is less precise, but the latter may suck in extraneous sources if anything is manually set as environment variables or something.
