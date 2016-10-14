From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Generate new R packages [help needed]
Date: Fri, 14 Oct 2016 15:06:33 +0000
Message-ID: <19532.c253827977@nixpkgs.nixlore.dev>
In-Reply-To: <19532@nixpkgs.nixlore.dev>
References: <19532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19532#issuecomment-253827977
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist, the file `pkgs/development/r-modules/default.nix` lists `TextoMineR` as a broken package and tries to mark it so in the package set -- which results in an evaluation error because that package no longer existst. If you remove the build from the list of "broken" overrides, then the error will go away.

Also, I've started a build of the new package set at http://hydra.cryp.to/jobset/nixpkgs/r-updates and this is bound to uncover many other evaluation errors (and build errors) that may need addressing.
