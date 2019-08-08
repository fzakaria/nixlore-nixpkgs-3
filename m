From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] emacs-packages: Drop deprecated package sets
Date: Thu, 08 Aug 2019 13:02:02 +0000
Message-ID: <66301.c519508246@nixpkgs.nixlore.dev>
In-Reply-To: <66301@nixpkgs.nixlore.dev>
References: <66301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66301#issuecomment-519508246
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I made a note of that `Note that I've left all derivations on purpose. I will make a follow up PR taking care of those once this one is merged.`

I see this as an excellent opportunity to clean up years of ad-hoc hacks and derivations.
While I'm a fan of aliases for backwards compat the current names we have are not matching well to the emacs ecosystem and I would rather drop them once and for all than having to keep aliases around for an eternity.
Personally I think the release notes as the correct place for this (and the release notes contains a warning about attribute names changing).

`scalaMode` for example becomes `scala-mode`. I've taken care to ensure that all packages that were previously available in `emacsPackages` are still available, just not under the same attribute names.

I'm open to keeping aliases for packages if people are vehemently for it but I really don't want to.
