From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 16:37:45 +0000
Message-ID: <85700.c617892183@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617892183
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark your examples:

- asciidoc
- ipe
- pidgin-latex
- sphinxcontrib-tikz
- texmacs

Are packages that actually produce documents. Moreover, they are used as dependencies within the Nixpkgs collection so it makes sense to make them wrapped in a somewhat configurable manner.

Contrary to these examples, texlab is just a language server, it won't crash or something horrible like that if it won't find a supported Tex distribution in it's PATH. Moreover: your wrapper fixes a sharp edge case: A case where a user is using Texlab, **and** they don't have a Tex distro installed at all. I can't imagine why'd someone have such a setup.

If we'll go your way, tectonic users (which I think is a large part of Texlab's users) will pay a price of inconvenience at their next update: They'll either notice the closure size increase and will be too lazy to investigate it. Or, they will investigate it and find this discussion, where most of the involved users where against the wrapper, and they'll conclude to either debate this in another PR (where they'd suggest to change the default) or to use an override.

My opinion, is that the **collective** inconvenience price is higher then the outcome.

It's OK to have opinions @MetaDark , that's why we are using GNU/Linux and not a closed source OS :). But, we need to get to a decision at some point. Hence I'd kindly ask @veprbl which has merge permissions to overrule this.
