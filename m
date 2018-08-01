From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default composer does not work with default php
Date: Wed, 01 Aug 2018 16:10:00 +0000
Message-ID: <44257.c409629583@nixpkgs.nixlore.dev>
In-Reply-To: <44257@nixpkgs.nixlore.dev>
References: <44257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44257#issuecomment-409629583
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the PHP packages are build for every PHP interpreter we provide. In order to use composer for say PHP 7.2, you would need to use `nix-env -iA php72Packages.composer`. Note here the `-A` flag; it is recommended to always use the attribute name, instead of the name of the package.
