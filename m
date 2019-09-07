From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual: docbook schema configuration uses missing path
Date: Sat, 07 Sep 2019 01:25:13 +0000
Message-ID: <24959.c529059357@nixpkgs.nixlore.dev>
In-Reply-To: <24959@nixpkgs.nixlore.dev>
References: <24959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24959#issuecomment-529059357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suspect that this only works for some users because some module puts `/share` into their `environment.pathsToLink`. I believe this kind of carpet bombing is not correct, see https://github.com/NixOS/nixpkgs/issues/47173.

Instead of setting global paths in you profile, I would recommend to follow the suggestion in https://github.com/NixOS/nix-pills#development, along with a simplified config from https://github.com/NixOS/nixpkgs/issues/68236
