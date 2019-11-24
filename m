From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Sun, 24 Nov 2019 21:44:32 +0000
Message-ID: <72722.c557931139@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557931139
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much progress today - I suspect something to do with ID mapping since everything is owned by `nobody`. Many packages suggest `idmapd` must be running on the client _and_ server, but more recent documentation suggests `nfsidmap` is necessary on the client, not `idmapd`. Starting `idmapd` on the client (requires enabling `services.nfs`) makes the UIDs correct, but write permission is still denied.

I suspect the missing factor is that `nfs-utils` does not pull in external `libnfsidmap`, which the read-me suggests is necessary (and old versions cause a similar bug to what we see). ~~I think `libnfsidmap` either recently split or merged from `nfs-utils`, and I'm not sure which way round it went~~ `libnfsidmap` was merged into `nfs-utils` in 2017, which is after the last release of `libnfsidmap` in 2014. So that shouldn't be the issue, but Debian still uses it for some reason, as well as an old version of nfs-utils (1.3.4)?
