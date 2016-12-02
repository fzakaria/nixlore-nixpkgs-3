From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Fri, 02 Dec 2016 10:44:48 +0000
Message-ID: <20844.c264426134@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264426134
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh :-1: on nix-shell shebang. and i tried to use them initially but i quickly needed more then what nix-shell shebang offered. 

@RonnyPfannschmidt @7c6f434c (update script in a separate file) as said firefox updateScript is still WIP, right now it was just easier for me to put it all in one file. Otherwise I would expect that if custom update script, and just one liner to create ``meta.updateScript`` which calls the updater.

@RonnyPfannschmidt (general update script) I'm sure as we go we will have many common update scripts. example from my current code would be a script which ["looks for latest revision in a branch"](https://github.com/mozilla-releng/services/blob/master/nix/tools/default.nix#L10) but i'm sure we'll invent some more

@RonnyPfannschmidt (update multiple derivation) for those derivations where you need to manage versions "in harmony" a namespace should already exists. majority of packages already works this way, eg. ``pythonPackages``, ``haskelPackages``, ``nodePackages``... then you register updateScript on the namespace itself. here are 2 examples update script which updates [node and elm packages](https://github.com/mozilla-releng/services/blob/master/nix/lib/default.nix#L388) and update script which [updates python packages](https://github.com/mozilla-releng/services/blob/master/src/releng_treestatus/default.nix#L63)

@7c6f434c (every updateScript needs to call pushd) I don't like this part either, ideally i would do this pushd/popd from an ``update.nix`` but I'm not sure it is possible to know the path of the expression. but i didn't look much into it. I would love to be proven wrong.

i hope i answered all the questions / concerns
