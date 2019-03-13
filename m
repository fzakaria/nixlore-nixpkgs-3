From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 13 Mar 2019 21:08:02 +0000
Message-ID: <56922.c472605983@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472605983
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests now enable `dnssec-signing` with the workarounds mentioned in https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-472484268. it is now checking for the existence of a DNSKEY record on the zone apex and a RRSIG record on the `www` resource record.

Edit: I'm just in the process of extending the tests to a master/slave setup, after which I would consider this pull request done.
