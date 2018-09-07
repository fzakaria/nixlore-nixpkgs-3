From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation changes have made undocumented, breaking changes to NixOS
Date: Fri, 07 Sep 2018 19:15:16 +0000
Message-ID: <46320.c419538451@nixpkgs.nixlore.dev>
In-Reply-To: <46320@nixpkgs.nixlore.dev>
References: <46320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46320#issuecomment-419538451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in the short term, the best I can think of doing is only have `system` have the `builtins.currentSystem` default, and make some third `config.resolvedLocalSystem` (without a corresponding `option.*`) which is both what is passed into nixpkgs and what the other packages reference.

In the long term, this duplication is a mess (even if we were to overhaul the module system to have the `self`-`super` distinction) and the only solution I see is to just provide `localSystem`.

Note that while I original did these changes with cross compilation in mind, their primary benefit is *not* that but being able to more precisely talk about the local system. For example, *native* compilation with musl cannot stem from any choice `system` because there's no way to distinguish between different ABIs/libcs for the same CPU+OS. (CC @dtzWill.)
