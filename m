From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Wed, 20 Jun 2018 11:08:53 +0000
Message-ID: <41939.c398712203@nixpkgs.nixlore.dev>
In-Reply-To: <41939@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#issuecomment-398712203
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I've never understood the criterion for which goes in `configuration-common.nix` vs `PostProcess.hs`, so I have no problem if you want it there instead and can assist.

> Furthermore, both of these libraries are core libraries in ghc 8.4.x and beyond, so these additions shouldn't be necessary for that compiler either.

Well, that would be adding a null dep then? Seems harmless enough. OTOH the effect of letting the wired-in-ness of libraries to pollute everything is quite messy.
