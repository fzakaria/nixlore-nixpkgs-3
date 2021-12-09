From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Thu, 09 Dec 2021 00:52:14 +0000
Message-ID: <77238.c989348912@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-989348912
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn2nix will [now](https://github.com/NixOS/nixpkgs/pull/119522) use the `integrity` field from `yarn.lock` when present (available from [at least 2018](https://github.com/yarnpkg/yarn/pull/6442)), which is typically sha512 for packages ¿uploaded to npm in the last X years? – for example, [`yarn.lock`](https://kolaente.dev/vikunja/frontend/src/commit/fe5770082a725351c6703e2c8d2585aac8a86bb3/yarn.lock) of a random modern project contains 319 sha1 and 1624 sha512 entries.

We probably still want to port the TOFU script https://github.com/NixOS/nixpkgs/blob/bb9bd465b625bfc971908c5d3d84ce517e1c0691/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js to a different hash schema and maybe even switch to TOFU for packages using sha1 in `integrity` field.
