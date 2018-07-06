From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphite-related packages should move out of pythonPackages
Date: Fri, 06 Jul 2018 15:45:40 +0000
Message-ID: <30891.c403071954@nixpkgs.nixlore.dev>
In-Reply-To: <30891@nixpkgs.nixlore.dev>
References: <30891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30891#issuecomment-403071954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just writing an issue about exactly this topic until I discovered there is already one, so I'm just copy-pasting my draft here.

---
In `python-packages.nix`, there are multiple packages related to Graphite, e.g. `graphite_web` and `whisper`. The current way of packaging them has some problems:

- The expressions are directly in `python-packages.nix` instead of in a subdir of `development/python-modules`.
- They use `name = graphiteVersion;`. This is possible but it would probably be better to just specify it for one package and refer to that from the other packages. Alternatively, we could have the version specified in every package and add an equality assertion somewhere.
- It should be checked which ones are really Python libraries and which ones are applications.
- They should generally brought up to date: `fetchPypi`, `pname`, ...

`pythonPackages.graphite_api` is also related to Graphite but does not use `graphiteVersion`. Why?
Anyway, the package should also be moved out of `python-packages.nix` and it would be nice to apply https://github.com/brutasse/graphite-api/pull/239/commits/842e93fc7d9736a3afa4cfbdeab39678ecf2c832 as a patch so it builds again and so we can get rid of `pythonPackages.flask_cache. See https://github.com/brutasse/graphite-api/pull/239.

cc maintainers @rickynils @offlinehacker
