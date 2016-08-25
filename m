From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP/RFC] Make `cmakeFlags` more ergonomic
Date: Thu, 25 Aug 2016 22:08:45 +0000
Message-ID: <17886.c242558717@nixpkgs.nixlore.dev>
In-Reply-To: <17886@nixpkgs.nixlore.dev>
References: <17886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17886#issuecomment-242558717
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat This is meant to simplify the 95% case, while still making the 5% case possible. I asked on #cmake and for `-D` and `-U`, order shouldn't matter (assuming uniqueness provided by sets and no globs for `-U`). In cases where order does matter (using some other flags), the `cmakeFlags.extraArgs` can be used, or `overrideDerivation` can be used to bypass the `mkDerivation` conversion and pass whatever value you want for `cmakeFlags`.

In general, I would like to see build tools move towards passing more structured data (like attribute sets) between themselves, and view the form in which they are passed (environment variables, command line flags) just as a serialization detail. I think Nix and nixpkgs can help with this by making structured data more available during building (attrsets, lists, JSON), hence the PR.

Supporting both styles will be hard to do. This change already breaks `overrideDerivation` (since `cmakeFlags` becomes a single string in the derivation), necessitating `overrideAttrs`. Since `cmakeFlags` is used less frequently than say `configureFlags`, I would prefer to just bite the bullet and change all uses in nixpkgs, add lots of documentation, and put this change in right after a NixOS release to provide users time to update.

Also, I'd like feedback on `overrideAttrs` as a (better IMO) alternative to `overrideDerivation`.
