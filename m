From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: Update to 0.16.1
Date: Mon, 22 Jun 2015 16:41:10 +0000
Message-ID: <8288.c114174245@nixpkgs.nixlore.dev>
In-Reply-To: <8288@nixpkgs.nixlore.dev>
References: <8288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8288#issuecomment-114174245
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh at line https://travis-ci.org/NixOS/nixpkgs/builds/67842378#L137 it tells you what it tries to rebuild.

you can then rebuild them locally yourself, using `nix-build`:
```
   % cd path/to/nixpkgs
   % nix-build -A  python34Packages.pandas -A python27Packages.pandas -A python33Packages.pandas
```
you can also trigger travis rebuild script yourself, by installing `nox` and running `noxreview wip` command:
```
   % nix-env -i nox     <- installing nox tool
   % nox-review wip   <- run this when changes are not commited
   % nox-review wip --against origin/master    <- run this when changes are commited
```
i personally use `nox` because is just more convenient.
