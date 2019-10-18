From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove networking.networkmanager.dynamicHosts
Date: Fri, 18 Oct 2019 12:55:32 +0000
Message-ID: <71337.c543728810@nixpkgs.nixlore.dev>
In-Reply-To: <71337@nixpkgs.nixlore.dev>
References: <71337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71337#issuecomment-543728810
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I commented on #71322 before seeing you opened this PR: https://github.com/NixOS/nixpkgs/pull/71322#issuecomment-543720804

I like to hear a little bit more about why you think this particular option is such a security risk that it needs to be removed from nixpkgs.

I agree with you on the flaws in its implementation (possibly misusing `/run/NetworkManager`), but my comment linked above offers a solution for that.

But security-wise: The option is disabled by default, and a user has to explicitly enable it and make a decision on which `uid` should have write permissions to the hosts dirs. I don't see a big security risk here. The documentation could be clearer on the security implications of enabling the option, though.
