From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Sat, 13 Jul 2019 08:06:25 +0000
Message-ID: <39416.c511100656@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#issuecomment-511100656
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happened now several times that `lib.version` ended up in a derivation because `rec` was not used. Yes, the use of `with lib` can be dangerous, but obtaining a `version` attribute from it is really annoying. We should not bring everything that is in `lib` in a certain namespace into top-level `lib`.

I very much want to get rid of `lib.version` in https://github.com/NixOS/nixpkgs/pull/64693.
