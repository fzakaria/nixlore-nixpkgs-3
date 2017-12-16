From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Sat, 16 Dec 2017 15:50:32 +0000
Message-ID: <32695.c352191581@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352191581
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it's any more burdensome. In both cases, if any dependency changes, you have to re-run the build outside of nix [...]

One can just invalidate `fetchMaven` `sha256`, and run `nix-build`. It will try to fetch (and currently, build), then it will show the new checksum. No need to do anything outside of Nix.

> If you have a bunch of maven builds, though, my approach lets you share all their shared dependencies in the nix store.

Most dependencies end up in uberjars. Also, Nix can dedupe these jars via `nix-store --optimize` if necessary, but yes, it will re-fetch same jars for every package.

Reimplementing native Maven fetcher is a bad idea: your fetcher won't handle classifiers, Maven repositories other than Central, exclusions, custom `destFileName` or `outputDirectory`, `stripVersion` flag, and probably a whole bunch of other corner cases I couldn't come up with right away: https://maven.apache.org/plugins/maven-dependency-plugin/usage.html
