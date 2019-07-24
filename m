From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix documentation
Date: Wed, 24 Jul 2019 13:47:04 +0000
Message-ID: <63639.c514639270@nixpkgs.nixlore.dev>
In-Reply-To: <63639@nixpkgs.nixlore.dev>
References: <63639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63639#issuecomment-514639270
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stumbled over [this change in the synapse nginx documentation](https://github.com/matrix-org/synapse/pull/5397/files) referencing a thing called “nginx uri canonicalization / normalization” - @Ekleog you did not have a trailing slash sneaking into your `proxy_pass`, did you? ;)

Generally we should write an integration test for the full setup described in the manual, for cases like this as a reproducible foundation to be able to split apart side effects from people's specific setups and actual bugs in the manual / software, and to detect breakage on updates of the related software.
My perl and general knowledge of NixOS testing facilities is bad, but I guess I'll eventually try that if no one else is faster.
