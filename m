From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 20 Dec 2026 15:14:00 +0000
Message-ID: <598096.c7889144792@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7889144792
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Order of preference for crypto libraries

IMHO we should outright ban any new package that falls into category 4 or higher in your preference order.
Does it make sense to add this to e.g. the nixos manual or contribution docs? IMHO we should have this written down somewhere in our documentation.

> We need to check all consumers of crypto libraries 

Meta-question, but given you seem to have thought more about this than I did: do you have a feeling, how much reusable tooling we can get out of this?
The chance I see in the current movement is that people get their inventory of cryptographic primitives in order such that another rollover (if P384 is the next) can be done much quicker.

> build reverse closure and find consumers (e.g. using nix-drv-index

Do you happen to have a smarter idea than per-module checks for software where these decisions are made in configuration?
As an example, nginx does `ssl_conf_command Groups "X25519MLKEM768:..."` to configure key exchanges. This is communicated via [`SSL_CONF_cmd`](https://docs.openssl.org/1.1.1/man3/SSL_CONF_cmd/) to openssl, so that's a symbol that doesn't exactly specify whether it's PQC or not.
