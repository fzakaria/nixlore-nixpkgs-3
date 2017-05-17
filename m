From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add piwik package and service
Date: Wed, 17 May 2017 13:02:59 +0000
Message-ID: <25266.c302083249@nixpkgs.nixlore.dev>
In-Reply-To: <25266@nixpkgs.nixlore.dev>
References: <25266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25266#issuecomment-302083249
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response.

[One of the recommendations](https://botbot.me/freenode/nixos/2017-04-17/?msg=84100151&page=1) was instead to use systemd-tmpfiles for ensuring directory structure beforehand. But if you want persistent directory structure (for databases and stateful config) an alternative would be adding a home for the program in as most modules do in /var/lib/. 

I've also considered using a lockdir (so it persists across boots) with an arbitrary version so I can check for its existence, if not, do changes and have a new directory tree setup, but then there is the problem of migrating the data by hand. Perhaps there is a way to do it in the spirit of Nix but making directories is easy enough as it is.

[This](https://github.com/florianjacob/nixpkgs/tree/piwik-package) is the branch, right?
