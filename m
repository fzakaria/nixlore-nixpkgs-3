From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeC: fix finding of libraries
Date: Fri, 22 Feb 2019 18:20:14 +0000
Message-ID: <56203.c466494941@nixpkgs.nixlore.dev>
In-Reply-To: <56203@nixpkgs.nixlore.dev>
References: <56203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203#issuecomment-466494941
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't these use stdenv? Not everything uses pkg-config and that's why we have an elaborate system of setup-hooks to handle these.

I am still a little skeptical that these belong in all-packages.nix. They aren't packages and they also aren't used by any other packages in all-packages.nix. That's not to say that they aren't useful, just out of scope for Nixpkgs. Can't they go in a separate repo?
