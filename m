From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: correct trusted_third_party_id_servers default
Date: Mon, 22 Apr 2019 15:58:07 +0000
Message-ID: <59880.c485458452@nixpkgs.nixlore.dev>
In-Reply-To: <59880@nixpkgs.nixlore.dev>
References: <59880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59880#issuecomment-485458452
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog thanks! :beers: 

@pacien without identity servers, you can't register e-mail addresses, even if they're just for password reset links, so in case we decide to deviate from the default, we should pair that with defaulting to host our own identity server. Probably mxisd, not sure how much sense it makes to self-host sydent if it doesn't federate.

While I agree with you in general, I think there is stuff with more impact, especially integration managers, which are used much more often, a gateway to self-host bots and bridges, and are a centralized service as well. As soon as we have a module for [dimensions](https://github.com/turt2live/matrix-dimension), we can start to think about deviating from the default integrations service to a self-hosted one.
