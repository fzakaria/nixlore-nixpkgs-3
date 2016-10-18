From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added package for dehydrated.
Date: Tue, 18 Oct 2016 17:04:48 +0000
Message-ID: <19651.r4712489@nixpkgs.nixlore.dev>
In-Reply-To: <19651@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651#pullrequestreview-4712489
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Note that there is also a `security.acme` NixOS module that does what you're trying to implement. Unfortunately, we chose to go with `simp_le` which sadly is unmaintained now. Moreover, it doesn't support the dns-01 challenge type which wasn't available when we built the module.

I've also created a nix expression for building dehydrated last weekend but never pushed it to nixpkgs because I wanted to rewrite the `security.acme` module to use dehydrated. Unfortunately, I found that it probably won't be too easy to maintain backwards-compatibility because some of the options are geared towards simp_le and dehydrated uses other formats and paths for account keys and cert private keys.

It would probably okay to change some options and recreate account keys, but the paths for certs and the private key should stay the same (fullchain.pem, key.pem). Are you willing to give it a shot? Just ask me here or in IRC if you have questions.
