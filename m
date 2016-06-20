From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get Nix to be a supported language on travis-ci
Date: Mon, 20 Jun 2016 17:24:12 +0000
Message-ID: <15749.c227209977@nixpkgs.nixlore.dev>
In-Reply-To: <15749@nixpkgs.nixlore.dev>
References: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749#issuecomment-227209977
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would there be any reason to have build matrices for Nix? I don't think we have any need to have different version of Nix  Could someone verify that the script works? We need to ping a Travis dev to let us test it on real Travis builders still.

I don't think this is necessary. We/Whoever can implement that if need arises

> I'm thinking of rewriting the /install part to use a customized install method that skips over some of the unnecessary stuff from "install-nix-from-closure.sh". I also haven't figured out the proper way to implement caching. Ideally we'd want the Nix binaries to be cached and perhaps some other commonly used binary caches.

Skip what unnecessary stuff? And what do we gain by skipping it?

> @domenkozar Is there a reason the travis script has to build NixOS/nixpkgs tarballs each time? https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/travis-nox-review-pr.sh#L34-38

Those two checks evaluate all packages and NixOS module to be sure evaluation still works.
