From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Sun, 12 Nov 2017 14:39:36 +0000
Message-ID: <31511.c343741862@nixpkgs.nixlore.dev>
In-Reply-To: <31511@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#issuecomment-343741862
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I was wrong, Frogatto's data is under CC-BY 3.0: https://github.com/frogatto/frogatto/blob/master/LICENSE

There are two problems with adding game data into the derivation:

1. Anura can't be used for game development, or even helping developers test the game ([new version of Frogatto is still in development](https://github.com/frogatto/frogatto/blob/master/ISSUE_TEMPLATE.md)), if game data is linked into read-only Nix store. It also means that we have to keep up with game updates (and both games are updated on daily basis).

2. I'd argue it's not the right place for game data to be. No one would distribute an audio player with complete set of all albums one might want to listen to. I don't see why this should be the case with game data.

There will probably be more games that use this engine in the future, and we shouldn't have to tweak the derivation when every new game comes out.

It's unfortunate that the engine itself doesn't do this already, but this could be solved by writing a wrapper that makes deeply symlinked (to the effect union mounted-like) temporary directory that stacks game engine on top of current working directory, which should be the game data folder.

At current form there is no sense in having this derivation at top-level.
