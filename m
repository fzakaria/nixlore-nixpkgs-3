From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about lua ecosystem progress
Date: Thu, 02 Sep 2021 22:14:40 +0000
Message-ID: <56398.c912096841@nixpkgs.nixlore.dev>
In-Reply-To: <56398@nixpkgs.nixlore.dev>
References: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398#issuecomment-912096841
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

status update:
I've recently merged : 
- https://github.com/NixOS/nixpkgs/pull/134336 that makes it possible to use a rockspec from the downloaded repo 
- the lua updater now shares code with the vim updater. It provides a single interface for both so it's easier to learn. It's also much faster than the old bash script https://github.com/NixOS/nixpkgs/pull/133296
- I've opened an issue about the format of luarocks.csv https://github.com/NixOS/nixpkgs/issues/136248
- added  luarocks autocompletion https://github.com/NixOS/nixpkgs/pull/136507

While investigating how to reconcile vim plugins and lua packages, I found out this luarocks config element
```
-- to create a flat hierarchy
lua_modules_path = ""
```
that creates a flat hierarchy and could reduce the number of nested folders in our nix packages.
