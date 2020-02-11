From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetch source and log hash when hash is missing instead of exploding
Date: Tue, 11 Feb 2020 08:33:50 +0000
Message-ID: <79077.c584525318@nixpkgs.nixlore.dev>
In-Reply-To: <79077@nixpkgs.nixlore.dev>
References: <79077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79077#issuecomment-584525318
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Putting in the hash of a different package in cargoSha256 for some reason starts fetching and building that package instead of the one for which you've specified the source.

That might be due to the fact that sources are looked up by that hash in the tarball mirror (name is ignored). So if you copy the exact hash from another packet, you actually get that other package! What you can do is copy a sha256 and replace a few chars with '0' to force download and hash calculation.

I agree it would be nice to not having to pass a correct length hash to get the fetcher to do its thing.
