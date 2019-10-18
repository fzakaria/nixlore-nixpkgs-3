From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove networking.networkmanager.dynamicHosts
Date: Fri, 18 Oct 2019 13:10:35 +0000
Message-ID: <71337.c543736579@nixpkgs.nixlore.dev>
In-Reply-To: <71337@nixpkgs.nixlore.dev>
References: <71337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71337#issuecomment-543736579
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like to hear a little bit more about why you think this particular option is such a security risk that it needs to be removed from nixpkgs.

The option is disabled by default, still it's advertised in the NixOS options documentation, so people might enable it because they think "it's a good idea".

Assume there's two users for whom this was configured , and one of this users gets compromised. It's possible to do system-wide DNS redirection attacks of the whole traffic. There's a reason on why `/etc/hosts` is only writable by root on regular distros, and why you need to use sudo to change most system-wide things.

On top of that, it's a feature that was implemented solely inside nixpkgs. There's no upstream NM "best practices", explaining that this is the recommended way for users to change `/etc/hosts` records, and I'm not aware of other distros providing something similar.
