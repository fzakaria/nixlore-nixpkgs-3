From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Tue, 20 Aug 2019 21:55:06 +0000
Message-ID: <66947.c523210462@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#issuecomment-523210462
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've figured out what's going on. This review was done on a different machine, whose `/etc/nix/nix.conf` doesn't match the one on my previous machine (in particular it's missing the `extra-sandbox-paths` that allows access to things like `/System/Library/Frameworks` because darwin impurity requires linking against the system for some of these frameworks). I'm re-running the review on my original machine and I'll figure out how to fix nix.conf on this one later.
