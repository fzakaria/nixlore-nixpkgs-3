From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Mon, 14 Dec 2020 09:59:47 +0000
Message-ID: <56985.r551210415@nixpkgs.nixlore.dev>
In-Reply-To: <56985@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#pullrequestreview-551210415
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This function implementation does too much by itself. Its implementation must be refactored by pulling out functions that perform the various tasks. Otherwise we'll end up maintaining multiple implementations of the same operations side by side.

I don't think a function with many parameters is a good replacement for something that can be expressed as set-like operations, because the structure of such an expression matters to the meaning. To illustrate (with bool ops instead), `(a && b) || c` is generally not equal to `a && (b || c)`, so the meaning of an expression `f { inherit a b c; }` is ambiguous without knowing the intricate details of `f` that aren't easily expressed in natural language docs.

We can only judge the value of `explicitSource` by knowing how users use the currently missing or undocumented functions. Recommending it may or may not be a mistake in this new situation. If the implementation of `explicitSource` is small enough, perhaps we can take the risk.

> The library functions existing so far are not straightforward to use correctly and are hard to remember. Consequently only few people use them.

We seem to lack the functions that make this easy. This PR has the right ideas for what those functions could be.

> The added approach is more about explicitly listing wanted files,
thus being more reliable.

:+1: this has been missing.

> The most common antipattern regarding the above is src = ./..
> To prevent it, we need to provide functionality that's straightforward to understand and convenient.

We need to _document_ the source functions _in the manual_ and update our examples.

A composition of well-named ~filters~ source operations will be even easier to understand than a set of parameters that don't exhibit their priorities at the call site.


##### The functions

The parameters are a good guide of what's missing.

 - Instead of `includeDirs`, we should have `unionSources` from list of sources to a single source starting at the longest common subpath.

 - ~`includeFiles` should be a function `[path] -> source -> source` the returns `true` for the paths and their ancestry without consulting the original source.~ `includeFiles` can be implemented with `unionSources`.

 - `excludeHidden` should be a function `source -> source`.

 - `pathComponentExcludes` should be a function `[string] -> source -> source`. Large part of its added value is that it only applies the excludes below `origSrc`.

 - `debugTraceEnable` should be turned into a function `source -> source`. Similarly, we could have `traceSourceWith : string -> source -> source` or `traceSourceWith : (path -> type -> string) -> source -> source`

 - `name` can be turned into a function too, to make the possibility of renaming more visible. `cleanSourceWith { inherit name src; }` will do the trick, or we could refactor `cleanSourceWith` to call the new renaming function.

Functions like these will make `explicitFilterSource` either redundant, or easy to understand and maintain.
