From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] World of Goo!
Date: Wed, 17 Oct 2012 20:54:45 +0000
Message-ID: <159.c9543451@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159#issuecomment-9543451
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I hope that you didn't coded this without being truly convinced about. As you said, they were just suggestions and I'm just a beginner with nix ;-)

The changes performed on the fetching is not working. It probably worked with you because the package was already copied and registered in your /nix/store. Unfortunately it seems that the problem is that nix is using curl to fetch instead of wget (wget can be recursive and fetch urls from a webpage content). I will see if I can submit a pull request to nix allowing this kind of situations. I'm not sure that this will be possible but I'll give a try. A quick fix would be to invoke the good wget command in the fetching phase instead of using the classical way.

I understand your issues about deep linking. I'm also bored about having so many different ways of fetching official redistribuables in general. Unfortunately, the only solution to this problem is information centralization between so many people at a very low level in the software world which seems to be simply not possible =/

As I'm just a beginner in nix\* I don't know if it's possible to prompt a license message at download time. I don't even remember if adobe products prompted their licences to me... In Arch Linux license files are copied in a /usr/share/licenses directory but it's not a standard at all.
