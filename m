From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Tue, 01 Nov 2016 05:10:30 +0000
Message-ID: <18380.c257490066@nixpkgs.nixlore.dev>
In-Reply-To: <18380@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#issuecomment-257490066
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

I addressed all the points in the latest commit, it looks cleaner now.

> We should check that f.type.name == name before interpreting f'.wrapped as being a list.

There was a problem with that as `f.type` is the unevaluated type function, so it is not easy to extract `name` from it.

I chose to add the `name` to the functor but let me know if there is a better way.

The commit also introduce a few other changes:
- `defaultFunctor` is now a function taking the type name.
- `defaultFunctor` `type` is automatically derivated from `name` (when possible).
- As `typeMerge` is now set by default, type merging was explicitly disabled for `submodule`
- explicit `typeMerge` for `separatedString` as string types with a different separator should not be merged
- more checks in `defaultTypeMerge`
