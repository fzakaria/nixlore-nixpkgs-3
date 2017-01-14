From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: enable charon-systemd
Date: Sat, 14 Jan 2017 06:57:22 +0000
Message-ID: <21872.c272606844@nixpkgs.nixlore.dev>
In-Reply-To: <21872@nixpkgs.nixlore.dev>
References: <21872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21872#issuecomment-272606844
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ip1981 configurations written in the old format cannot load on boot because some daemon isn't ready yet and because the old method (the `ipsec` command) is asynchronous. See the reply to the mail in the mailing list. Surely that's a real reason? 

I mean another solution could be to change the service to make sure charon is loaded first, but it would be putting effort into fixing something that's outdated anyway. Strongswan clearly want people to use the new swanctl.
