From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ideas about options in NixOS
Date: Sat, 05 Aug 2017 15:56:28 +0000
Message-ID: <27927.c320451368@nixpkgs.nixlore.dev>
In-Reply-To: <27927@nixpkgs.nixlore.dev>
References: <27927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27927#issuecomment-320451368
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if a warning for setting default values is a good thing: Some people might want to set defaults explicitly, in case they change later, or just to be sure. But then again, if it's not a strict 'warning', but rather a 'note', I don't think anyone would mind that. A potential disadvantage of this (if it's applied to all options), is increased `nixos-rebuild` time, which is already pretty long..

As an alternative I've been thinking of is to make a package that takes your configuration.nix and minimizes it by removing options set to defaults, as an on-demand optimization. This may be a bit tougher to make, but it has the advantage of not making rebuilds longer and not spitting warnings/notes.
