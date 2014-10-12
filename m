From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Sun, 12 Oct 2014 20:48:11 +0000
Message-ID: <4499.c58821890@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58821890
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: It seems some of the new plugins still use git hash as version.

I assume there are no release / git tags for these plugins? Since we don't package multiple variants (e.g. stable and bleeding edge), I don't think having "-git" in package name is needed. (And if it did, "git" should be part of the package attrname too.)

Speaking of package attrnames, they should have dashes instead of camelCase, to match package name. (Yes, there are offenders already in nixpkgs, but we're trying to clean up.)

Note that simpleDerivation does not add any prefix to plugin names. So that, for example, the "rust-..." thing being added here will be named "rust-..." in nix-env too. Until we add something like `namePrefix ? "vimplugin"` in simpleDerivation, plugins should add a prefix themself.
