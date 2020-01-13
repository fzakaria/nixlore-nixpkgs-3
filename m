From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: password-store-1.7.3 fails to build on darwin
Date: Mon, 13 Jan 2020 16:41:36 +0000
Message-ID: <58975.c573756118@nixpkgs.nixlore.dev>
In-Reply-To: <58975@nixpkgs.nixlore.dev>
References: <58975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58975#issuecomment-573756118
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also occurred in https://github.com/NixOS/nixpkgs/issues/60313, and was worked around by disabling tests on Darwin. Users cannot do this with `pass` because of the way the `pass` derivation is built, which makes it impossible to alter how it builds `password-store` (as described in #73701).
