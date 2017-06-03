From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not verify SSL peer when fetching sources
Date: Sat, 03 Jun 2017 02:01:33 +0000
Message-ID: <26273.r41910407@nixpkgs.nixlore.dev>
In-Reply-To: <26273@nixpkgs.nixlore.dev>
References: <26273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26273#pullrequestreview-41910407
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I disagree for several reasons:

1. Authenticity is just one feature of SSL, the privacy of our users is also paramount.
2.  Our update strategy is frequently TOFU, or"break the hash then use the fixed one," and I don't want to require a user upstream their packages in order for them to find out their upgrade was pwned.
3. cacert is a dependency of the fixed output derivation, which means if cacert changes all fixed outputs don't have to be updated.

I think the upsides here are very minimal, for potentially tragic downsides.
