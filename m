From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Tue, 14 Apr 2020 22:44:37 +0000
Message-ID: <83171.c613717300@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-613717300
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  but I didn't know it was this complex!

Yeah, that's why I initially went for some simplier sanity check.

> And why should the original crypt hash and PBKDF2 fail when they could be supported?

I could handle the PBKDF2 case by complicating a bix the regex, but allowing the original DES is really asking for false negatives: 8 bytes alphanumeric ASCII. It will match pretty much everything. Also I think the number of NixOS users having DES hashes in 2020 is 0.
