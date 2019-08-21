From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Wed, 21 Aug 2019 08:14:29 +0000
Message-ID: <67076.r277624961@nixpkgs.nixlore.dev>
In-Reply-To: <67076@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#pullrequestreview-277624961
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds with nix-review on Nixos and resulting binary appears to work in that it lets me start a game. 

When I run `nix-build -E 'with (import ./. {}); keeperrl.override{ unfree_assets=true; }'` I get the expected message that the assets are missing. I cannot say whether they are put in the correct place as I do not have them to check.

The play-keeper wrapper does not run at all with error
```
FATAL sokoban_input.cpp:7 : input is false. Failed to load sokoban data from ./data_free/sokoban_input.txt
```
