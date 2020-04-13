From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split lego state directories causes account rate limits
Date: Mon, 13 Apr 2020 23:30:53 +0000
Message-ID: <85152.c613146640@nixpkgs.nixlore.dev>
In-Reply-To: <85152@nixpkgs.nixlore.dev>
References: <85152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85152#issuecomment-613146640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use different key types (to serve both RSA and ECDSA certificates for the same domain), or perhaps set other alternate names.

In terms of `accounts` directory sharing, I increasingly think that the only permissions option that makes sense from a privilege separation point of view is to have `/var/lib/acme` unconditionally owned by `acme:acme` and just selectively add other services like nginx to the acme group for read access (per https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-611076794).
