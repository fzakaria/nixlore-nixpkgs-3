From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/ipv6: Specify port in curl
Date: Sat, 15 Dec 2018 06:40:18 +0000
Message-ID: <51274.r185345196@nixpkgs.nixlore.dev>
In-Reply-To: <51274@nixpkgs.nixlore.dev>
References: <51274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51274#pullrequestreview-185345196
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While testing `curl` is out of scope for the IPv6 test, it has however caught a real bug here (which according to [this comment](https://github.com/NixOS/nixpkgs/pull/50905#issuecomment-440925725) might the reason for the cherry-pick from upstream). So instead of adding workarounds for a thing that will cease to be a problem once #50905 lands in master I'd rather opt to either not merge this or make sure this will be reverted once ed08ff457534ea1cf90857ff79624540fe527d6f hits `master`. One way could be to add another `$client->fail` without the port number to make sure the test fails again once the commit lands in `master`.
