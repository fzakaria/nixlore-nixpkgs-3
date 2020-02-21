From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: don't build from sources
Date: Fri, 21 Feb 2020 16:07:18 +0000
Message-ID: <80370.r362739164@nixpkgs.nixlore.dev>
In-Reply-To: <80370@nixpkgs.nixlore.dev>
References: <80370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80370#pullrequestreview-362739164
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the inconvenience!

No worries! It was a great effort since source-builds should be preferred over pre-built binary blobs in general IMHO. Also, the error is pretty hard to catch and reproduce (already seen several hash-updates in this package that weren't reproducible by everyone).

@gnidorah the change seems mostly fine, I have two questions though:

* I stopped rambox 0.7.3 (from a fairly recent `release-20.03`) and ran `./result/bin/rambox` after building it on your branch. The program worked fine, however *all* of my tabs were gone. After stopping this rambox process and reopening the one I installed globally, the tabs reappeared. Do you know if this is somehow related to the environment `rambox` is started in or an actual regression of your patch? In case of the latter it would be awesome if you could either try to find a fix or document this in the release notes at least.

* The comment at the top of `fetchNodeModules.nix`says that `Only npm >= 5.4.2 is deterministic`. So is there any chance to provide another fix atm? (or is it known what caused the issues?).
