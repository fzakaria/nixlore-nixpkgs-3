From: "gomain" <gomain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed binary with duplicating name not added to path: case of npm.
Date: Sat, 26 Oct 2019 15:41:53 +0000
Message-ID: <71315.c546613797@nixpkgs.nixlore.dev>
In-Reply-To: <71315@nixpkgs.nixlore.dev>
References: <71315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71315#issuecomment-546613797
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another neater workaround is to install [`nodejs-slim`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix) (which is basically nodejs `--without-npm`). Then install, separately `nodePackages.npm`. Npm will still depend on its own copy of node, so the

> setting npm config scripts-prepend-node-path to true

still applies.
