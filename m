From: "mb21" <mb21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Sat, 17 Aug 2019 08:41:59 +0000
Message-ID: <66716.c522217897@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-522217897
X-GitHub-Login: mb21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply! I actually stumbled over this when using `bundix` and the http requests from inside ruby failed... so I'm not sure using a different cert file for curl and openssl would make things more understandable...

Currently, `NIX_SSL_CERT_FILE` points to `/no-cert-file.crt` in a pure shell. Couldn't it just point to a bundled fallback cert file if the user doesn't set `NIX_SSL_CERT_FILE` to something else in the derivation or wherever (sorry if this doesn't make sense, I'm still fairly new to nix). Ideally, this would be a dependency of `builtins.currentSystem` on macOS?
