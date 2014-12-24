From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: are (mostly) broken
Date: Wed, 24 Dec 2014 12:47:16 +0000
Message-ID: <5450.c68050278@nixpkgs.nixlore.dev>
In-Reply-To: <5450@nixpkgs.nixlore.dev>
References: <5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5450#issuecomment-68050278
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric @offlinehacker Hi, integration of the new npm2nix is possible, but it has one major drawback. It relies on a trick in which Nix expressions are generated inside a derivation that gets imported, which is a controversial feature. @rbvermaa for example was very critical about this and I also want to avoid it if I can.

Although the new npm2nix works fine for me, I'm not sure this issue is a blocker. I have an alternative solution in mind in which I try to propagate the resolve dependencies ahead of time (e.g. npm2nix calculates them and generates the expressions accordingly), but that generates bigger and more complicated Nix expressions and requires a bit of work.

We can also simply accept that the new npm2nix has this drawback, proceed, and solve this issue later.

I'm not sure what you think?
