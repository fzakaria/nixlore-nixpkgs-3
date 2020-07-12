From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg22: reproducible build
Date: Sun, 12 Jul 2020 19:16:48 +0000
Message-ID: <87908.c657263495@nixpkgs.nixlore.dev>
In-Reply-To: <87908@nixpkgs.nixlore.dev>
References: <87908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87908#issuecomment-657263495
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Is that correct, or am I misunderstanding?

Slight misunderstanding. You are right about reproducibility in general, but we have a special setting here: There is a timestamp for the source in the file that is touched. This timestamp is delivered in the source tarball.
The nix derivation patches the sources of the documentation, which in turn makes `make` (correctly) believe the timestamp in the file is outdated, since the file holding the timestamp is older than the latest timestamp of the documentation sources.
So this timestamp is regenerated. But this timestamp is also used to print the release date in the source documentation, so it should neither be the current system time or epoch or some other arbitrary value. Touching the timestamp file avoids its rebuild and everything is fine.
Based on these observations upstream started to respect SOURCE_DATE_EPOCH, but in our case we would have to extract the desired timestamp first, then keep it in SOURCE_DATE_EPOCH. Simply touching the timestamp file is working fine and the least invasive option to choose.
Everything else about the build was already reproducible afaik. Only having the build time show up in the documentation was left to fix.

To sum up (and answer you question). While the `touch` is impure, we don't care about the timestamp of the touched file w.r.t. to the build outputs, but about protecting the file's content from being touched by `make`.
