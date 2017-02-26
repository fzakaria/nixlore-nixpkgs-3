From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Sun, 26 Feb 2017 19:00:00 +0000
Message-ID: <19050.c282578141@nixpkgs.nixlore.dev>
In-Reply-To: <19050@nixpkgs.nixlore.dev>
References: <19050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050#issuecomment-282578141
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that this now has the `checkPhase` suggested by @nbp. I've tested it locally and it works fine, but seeing as it changes `writeTextFile` I wonder about the rebuild impact of this change?

Also, I notice that it no longer puts the resulting script under `$out/bin`, which somewhat disagrees with how other `*Bin` builders work.
