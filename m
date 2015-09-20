From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 0.9.9 -> 0.10.2
Date: Sun, 20 Sep 2015 18:40:36 +0000
Message-ID: <9964.c141820331@nixpkgs.nixlore.dev>
In-Reply-To: <9964@nixpkgs.nixlore.dev>
References: <9964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9964#issuecomment-141820331
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the problem is that handbrake basically ships with its own build system and in order to fix statefulness, reduce duplication and build time I split out their patches and made it build with the relevant Nix packages.

This is a bit of work but the other packages in NixPkgs benefit from it.

Alternative is to make a wrapper build that requires all the sources Handbrake wants, puts them together in a build directory and then runs the Handbrake builder. Less admin work, more resource wastage.
