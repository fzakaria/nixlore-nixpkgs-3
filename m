From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 19:52:00 +0000
Message-ID: <31381.c342938774@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342938774
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While older Node.js versions don't come with a usable npm, all it would take to support this is a npm package (npm install npm@latest).

Right, this is why I said "as soon as NodeJS 4 and 6 are EOLed".

I didn't intend to replace node2nix immediately, I've just realized while reading through this code (and the linked issues) that NPM made a huge progress regarding deterministic builds (that actually work in comparison to all these weird npm-shrinkwrap issues I had in NPM 3.x :-D).

> I can already think of some projects where more is needed than just a drop-in replacement for thenode_modules/ folder.

you mean node packages where you need extra dependencies that need to be adjusted using the override-capabilities or are there any further issues?

The reason why I asked about this is because it seems to be an interesting approach, however I we should discuss any further details about this in a special ticket :-)
