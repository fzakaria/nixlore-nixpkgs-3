From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: fix documentation
Date: Wed, 26 Jun 2019 19:47:21 +0000
Message-ID: <63639.c506019070@nixpkgs.nixlore.dev>
In-Reply-To: <63639@nixpkgs.nixlore.dev>
References: <63639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63639#issuecomment-506019070
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run it without the suffix as well, and took it from the official documentation: https://github.com/matrix-org/synapse/blob/master/docs/reverse_proxy.rst

@Ekleog My guess would be that you don't have the `proxy_set_header X-Forwarded-For $remote_addr;` as in the upstream documentation and this is what's allowing nginx to work without the suffix. This header line is added by having `services.nginx.recommendedProxySettings = true;`, do you have that setting? I admit though that the block of recommended*Settings in the manual is easy to miss, and it probably doesn't get across that Proxy and Gzip are really not optional for the whole thing to work.
