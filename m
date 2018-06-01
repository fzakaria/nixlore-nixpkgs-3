From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.79.223.g92622cc2-21 -> 1.0.80.480.g51b03ac3-13
Date: Fri, 01 Jun 2018 13:22:10 +0000
Message-ID: <41356.c393878691@nixpkgs.nixlore.dev>
In-Reply-To: <41356@nixpkgs.nixlore.dev>
References: <41356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41356#issuecomment-393878691
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that you don't need to update the sha256 of this? https://github.com/NixOS/nixpkgs/pull/41356/files#diff-ece7f62a737100ec76df43623faba00aR54

> To get a sha256 hash of a new source, you can use the Trust On First Use model: use probably-wrong hash (for example: 0000000000000000000000000000000000000000000000000000) then replace it with the correct hash Nix expected.

If you have the old hash of the package in your store, nix will use that regardless if you change the version number.

And secondly it would be nice if you amended your commit to say: `spotify: fromVersionNumber -> toVersionNumber` as title in the commit message.
