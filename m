From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add sup expression
Date: Thu, 13 Jun 2013 04:09:29 +0000
Message-ID: <610.c19371072@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610#issuecomment-19371072
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnupg` wasn't building on Darwin:
- it didn't have access to `iconv.h`, so I added `libiconv` to the build inputs
- a spelling error in the gnupg source wrapped in a preprocessor conditional (only called when built on Darwin)

But `gnupg` is required to build `gpgme` (which in turn is required to compile the native extensions for the `ruby-gpgme` gem).

Changed to "ruby-gpgme-1.0.8".
