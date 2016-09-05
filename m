From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Mon, 05 Sep 2016 21:57:55 +0000
Message-ID: <18142.c244815351@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-244815351
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One approach I can think of (no idea if it is realistic or not), would be to define a function `relevant :: Config -> Bool` in the test, so by passing `config` to it, we can decide if the test is relevant for a particular config.

The downside of this is that once modules are refactored it's very likely that people forget to adapt the test definitions.

In `vuizvui` the tests are defined by a module option so defining a test in a module's config is tying it to the module, [like this](https://github.com/openlab-aux/vuizvui/blob/4fca46cfcfd9c80f8beb76d053e157d5c31ddcd4/modules/programs/gnupg/default.nix#L104) (of course this currently uses lists of lists instead of a list of test attributes, because right in `<nixpkgs>` it's not possible to reference tests directly within the module system).

Of course this has the downside that it's no longer that easy to enumerate _all_ tests, except by using a dummy config that enables all modules with tests.

Another thing I'm interested is having NixOS tests for normal packages, like for example for Chromium. Possibly also tied to whether such a package is defined in `systemPackages`. The implementation for this could be done by mapping through `systemPackages` for packages that define a `meta.test` attribute.

> - there is no need to declare a new option in every module

Why would one need to declare an option for a test?
