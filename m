From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: support for 2.4.1 & 2.4.4
Date: Fri, 19 Dec 2014 10:34:56 +0000
Message-ID: <5364.c67622336@nixpkgs.nixlore.dev>
In-Reply-To: <5364@nixpkgs.nixlore.dev>
References: <5364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5364#issuecomment-67622336
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is a breakage, but indirectly, we use cberl, which directly uses libcouchbase. Cberl recently threw in a slew of changes which broke our code. Cberl is an Erlang module which to my knowledge isn't supported by nix via a rebar2nix effort. Though as I cannot correctly run chaatz-ejabberd as a nixpkg install (as it needs to be configured by configuration.nix) I am unable to test it via my testing nix container. I'm coding via nix-shell atm. So the only change was to add a git revision to cberl in my rebar.config script and make sure it uses the version corresponding to libcouchbase 2.4.1. We'll be changing our cberl calling code so that it supports cberl HEAD shortly.  (gosh that was convoluted - sorry :) (it's just come to my knowledge that libcouchbase has just been updated to 2.4.5 geez)
