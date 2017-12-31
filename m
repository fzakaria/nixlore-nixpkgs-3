From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windows Cross Compilation
Date: Sun, 31 Dec 2017 00:44:43 +0000
Message-ID: <33182.c354577884@nixpkgs.nixlore.dev>
In-Reply-To: <33182@nixpkgs.nixlore.dev>
References: <33182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33182#issuecomment-354577884
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bnikolic ah yes that is true, and sadly by design. Use `buildPackages.foo` instead of `packages.foo`. The splicing I do in `callPackage` is a rather gross hack for backwards compat, but just a world without that is unfortunately rather verbose. Something like `p: with p; [ ... ]` as the argument (c.f. @nbp's https://github.com/NixOS/rfcs/pull/3) is a potential good solution.
