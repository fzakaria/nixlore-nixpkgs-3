From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: init vis at 0.2x (nightly)
Date: Fri, 15 Apr 2016 20:06:42 +0000
Message-ID: <14737.c210620576@nixpkgs.nixlore.dev>
In-Reply-To: <14737@nixpkgs.nixlore.dev>
References: <14737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14737#issuecomment-210620576
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git-1970-01-01` isn't a valid version, either; the Nix tools would parse the resulting `name` as a package named `vis-git` with version `1970-01-01`. The purpose of the `-git` prefix is to identify the package as a snapshot, which I think your initial use of "nightly" communicates much better. In any case, the qualifier does not pertain to the version per se, the idea is to have what amounts to a separate namespace for snapshot packages alongside released packages.
