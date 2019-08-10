From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draftsight: 2018SP2 -> 2019SP0
Date: Sat, 10 Aug 2019 11:51:45 +0000
Message-ID: <65065.c520142897@nixpkgs.nixlore.dev>
In-Reply-To: <65065@nixpkgs.nixlore.dev>
References: <65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65065#issuecomment-520142897
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I don't see it using anything qt related anywhere in the expression.
Then I noticed that it bundles everything lots of things, included qt libraries and that includes its plugins.

The reason wrapping had no effect is because it's already wrapped and `wrapQtAppsHook` ignores this.

So to fix this we should probably
* use qt5's mkDerivation
* drop manual wrapping in `installPhase` (note the symlinks to bin still need to be made)
* add the args makeWrapper was already given to `qtWrapperArgs`

Then you have to set `qtPluginPrefix` to the appropriate directories in the output.
I think that's
* draftsight/opt/dassault-systemes/DraftSight/PlugIns/QtPlugIns

cc @Hodapp87
