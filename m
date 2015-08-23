From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.nsd.zones.<name>.data: Do not interpret '$' sign.
Date: Sun, 23 Aug 2015 14:43:49 +0000
Message-ID: <9284.c133852594@nixpkgs.nixlore.dev>
In-Reply-To: <9284@nixpkgs.nixlore.dev>
References: <9284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9284#issuecomment-133852594
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch however will break all nsd configurations out there—should we add some kind of notification/warning when building the new configuration?

I added some documentation for it.  Nix is not made to do some string processing, ideally we should request nsd to verify that the zone file is correct.  Would there be a way to do so?
