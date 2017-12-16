From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 23:43:43 +0000
Message-ID: <32732.c352220005@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352220005
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the variables do not have to be set before launching `nix-daemon`: `nix-build`/`nix-env`/etc should pass them to the daemon.

> Is it viable to have a global netrc file, configured in nix.conf, that nix-daemon picks up and passes to every fetchurl call

This is not exactly what you are asking for, but `nix.conf` has `sandbox-paths` which extends the solution with reading from file to users with sandbox. People may set `NIX_PATH=netrc=/path/to/netrc`, add `/path/to/netrc` to `sandbox-paths` if they are building in the sandbox, and your fetcher will be able to copy netrc from `<netrc>`.
