From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP/RFC: stdenv: deprecate passing a string for configureFlags
Date: Fri, 26 Aug 2016 14:17:40 +0000
Message-ID: <15799.c242747833@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242747833
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing an array of strings is equivalent to passing a concatenated string interspersed with spaces. So deprecating strings doesn't really accomplish anything except a huge amount of code churn. The reason for `configureFlagsArray` is that you cannot include whitespace in values, i.e. `configureFlags = [ "foo bar"]` is equivalent to `configureFlags =  "foo bar"` (so passes _two_ arguments). Enforcing `configureFlags` to be an array may give the false impression that it's "safe" to pass arrays via derivations attributes. (Hackery like using tabs as separators isn't really a solution IMHO.)

However, it would be great if Nix had a way to pass real arrays (and even simple attribute sets) to builders. But that would require some not entirely trivial changes (e.g. the .drv file format would have to support arrays in environment variables)
