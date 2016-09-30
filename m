From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python ecosystem improvements (placeholder issue)
Date: Fri, 30 Sep 2016 04:44:58 +0000
Message-ID: <1819.c250657633@nixpkgs.nixlore.dev>
In-Reply-To: <1819@nixpkgs.nixlore.dev>
References: <1819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1819#issuecomment-250657633
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in need of "improved" solution for managing a lot of  in-house packages in setup, where we have normal python package development and custom nix channel.

I'd prefer to have default.nix in each package repository to easily get development environments for each package. Yet, I would not like to manage duplicate buildPythonPackage-derivation in our in-house channel repository.

Have you ever considered somehow supporting explicit release.nix / default.nix in Python source packages? Could it be any more dangerous than what setup.py already is?

For my own usage, I might simply check if the package has default.nix, expect it to have buildPythonPackage derivation and call that.
