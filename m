From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard Interface Setup should be more resilient & user friendly
Date: Tue, 12 Jun 2018 01:23:10 +0000
Message-ID: <41874.c396435826@nixpkgs.nixlore.dev>
In-Reply-To: <41874@nixpkgs.nixlore.dev>
References: <41874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41874#issuecomment-396435826
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem happy when `wg0` already exists...

I have done two things, both of which were necessary, to resolve this:

1. Delete the `wg0` link manually (`sudo ip link wg0 delete`)
2. Make sure the path to the private key exists (if not, you get a different failure in the journal, with `fopen` failing).

(It's possible that fixing the private key path and rebooting would have been sufficient).

I'm leaving this open for two reasons:
1. The user should receive a better error message in both cases.
2. Given that we're in NixOS, we should assume full control of the interface and just re-configure it, instead of failing in the setup script.
