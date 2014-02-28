From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Fri, 28 Feb 2014 14:47:16 +0000
Message-ID: <1828.c36356784@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36356784
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Debian's resolvconf and openresolv are _supposed_ to be the same, but I think we're hoping that openresolv is somehow broken. It's possible; I'm not aware that any other distro has ever relied on NetworkManager+openresolv. Debian and Ubuntu certainly used Debian resolvconf only.

The other possibility is that NetworkManager's resolvconf integration is broken. Right now, this looks like the likelier scenario, unfortunately. I want to rule it out because I don't have high hopes for fixing NetworkManager. It seems like resolvconf support is abandoned upstream.

Also, please ignore what I was saying yesterday about using dnsmasq in place of nscd's hosts cache. That's obviously wrong. I don't know what I was thinking :)
