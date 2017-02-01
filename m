From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Wed, 01 Feb 2017 22:28:23 +0000
Message-ID: <21875.c276803692@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276803692
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar , exactly, the order in which the `typeMerge` functions are called is not specified which implies that yes, they would have to be **commutative** and **associative**.  The associativity sounds hard to achieve if you want to consider both sides of the `coerceTo` type.

I would say, the easiest way forward I would recommend is only make this type mergeable with its identical counter-part, and not with the `finalType`.
