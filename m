From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redundant option for specifying ip address?
Date: Fri, 26 Jan 2018 00:16:04 +0000
Message-ID: <34257.c360644382@nixpkgs.nixlore.dev>
In-Reply-To: <34257@nixpkgs.nixlore.dev>
References: <34257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34257#issuecomment-360644382
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, using `ipAddress` or `ipv6Address` is equivalent to adding another entry in the list `ip{4,6}`.
`ipAddress` basically exists for historical reasons as `ip4.*.address` was added later to allow to multiple addresses on the same NIC.

The network interfaces module is rather messy, If you are interested I made an attempt to clean it up a bit in #27688.
