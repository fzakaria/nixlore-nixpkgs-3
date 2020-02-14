From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Fri, 14 Feb 2020 02:10:41 +0000
Message-ID: <78810.c586063465@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-586063465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Removed my attempt to remove Mastodon's `package.json` from Nixpkgs. I'm not sure why it has to be in the package directory instead of using the one in `src`, but it broke one of the `grahamcofborg-eval` tests.  It was an attempt to reduce the amount of data this package adds to Nixpkgs, but it would have only saved 6kb.

The way yarn2nix works it converts the contents of package.json to a nix expression and uses those values for example to set the version attribute of the derivation. It is necessary to build the source derivation to determine the derivation attributes, making it a kind of import from derivation thing which is disabled on hydra and ofborg.
