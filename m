From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Tue, 27 Nov 2018 18:14:19 +0000
Message-ID: <51079.c442161457@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-442161457
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `env` attribute most definitely *won't* refer to `./.`. That attribute has no references outside of `nixpkgs`. Now, if you instantiate `env` for a package that you've defined locally, then the definition is yours; you are free to add all kinds of filters to ignore non-relevant files from `./.`, i.e. using `stdenv.lib.cleanSource` or `stdenv.lib.cleanSourceWith`. However, that's your responsibility; Nixpkgs can't do that for you.
