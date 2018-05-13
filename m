From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Sun, 13 May 2018 05:44:11 +0000
Message-ID: <25212.c388603167@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-388603167
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I found the problem. The short answer is cc-wrapper depends on binutils, whose setup hooks changes the PATH to include .

The long answer has to do with a) the fuzzy way deps work on master b) the non-compositionality of `.override`, two separate nasty corners of things. The wrappers probably shouldn't change the PATH anyways, but more immediately that setup hook shouldn't be run, because bintools-wrapper is a run-time dep. It indeed wouldn't be because cross gets rid of the fuzzy dep logic that runs it, except `stdenvNoCC` `.override`s stdenv again throwing away the previous changes. Shit show!

I need to make a patch making it easier to opt out of fuzzy-deps anyways, and I'll include this in that.
