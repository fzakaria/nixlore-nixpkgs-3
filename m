From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Fri, 12 Apr 2019 09:43:08 +0000
Message-ID: <59344.c482510761@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-482510761
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This post: syntax/semantics/ergonomics

I quite like the `rootPackage.withPackages (p: with p; [ a b c ])` pattern.

Under what circumstances should it be considered meaningful to include non-child packages of the rootPackage in the list? Are there conditions where it's useful to pass in external packages? Say, something like `python37.withPackages (p: [ pkgs.hello ])`, or should the intended result of such a thing be achieved some other way?
**Edit**: a use case may be hybrid environments like interfacing between Python and R?

This should not be the same as accepting out-of-tree plugins; I think it would be reasonable to accept something like functions in the plugin list, where during evaluation the root package is applied to the plugins if necessary, and passed on to another builder (or some similar approach).
This is done in my current implementation of ghidra plugins because they need access to a build script located in the root package. (TODO substantiating example)

Alternatively, external overrides should be applied strictly through some pattern like the following:
`(rootPackage.overridePackages { d = parent: ...; }).withPackages (p: with p; [ a b c d ])`
The `parent:` parameter may lead to infinite recursion with improper use? (This is the kind of thing that might be useful to mention in API docs, if it's not possible to reasonably prevent altogether)
Though I find the parenthesization a bit awkward.
