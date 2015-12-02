From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geolite-legacy: Switch to mirror with stable URLs.
Date: Wed, 02 Dec 2015 01:00:52 +0000
Message-ID: <11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11395
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files seem to change even on a per-minute basis, so we really can't rely on the upstream URLs at all.

I've tried to find another mirror on the net, but haven't found anything than the Fedora one (http://pkgs.fedoraproject.org/repo/pkgs/GeoIP/) and some outdated Git repository. Both unfortunately do not have a recent enough version, so we would essentially have to downgrade.

So I decided to set up a mirror by myself and I've put it in front of the "urls" attribute, because if the upstream URL has a hash mismatch, another URL isn't tried.

The reason why I've still kept the upstream URL is because updating these packages still should be done using the upstream URL, so that if I happen to go nuts (you'll never know) and tamper with the mirror, nobody gets hurt except for getting a hash mismatch.

Also, I've changed the version to reflect the Hydra build number, so we don't need to do bookkeeping on two values.

The new version numbering scheme is also backwards-compatible, because it exceeds the value of the 4-digit year already.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11395
base-commit: 7afc07713985a8c901a71c835504e0f15996d567
