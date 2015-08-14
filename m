From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm: add the platform and helpful scripts
Date: Fri, 14 Aug 2015 09:33:23 +0000
Message-ID: <9233.c131047226@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131047226
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. This is the Elm platform without any Elm packages in Hackage sense (well, there are technically several packages for `elm-reactor`, but they are isolated), consisting of a compiler, a REPL, a debugger and Cabal-like utilities -- I felt that this is more a "compiler" than "modules".
2. The upstream has stopped updating Hackage packages and promotes their own build script which checks out specific git tags and builds a sandbox. I'm using a small Ruby script to generate needed packages from their specification. For instance, `elm-compiler-0.15.1` is not on Hackage.

EDIT: Elm does have a package library, but I don't see any use case or a way to package it -- it would require changes in their package manager.
