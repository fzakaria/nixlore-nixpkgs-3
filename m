From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild dry-build" just built something.
Date: Fri, 18 Nov 2016 11:44:20 +0000
Message-ID: <20422.c261513376@nixpkgs.nixlore.dev>
In-Reply-To: <20422@nixpkgs.nixlore.dev>
References: <20422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20422#issuecomment-261513376
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behavior. It needs a build of cjdns at eval time to add stuff to `extraHosts`.
The only obvious way around the need for import-from-derivation is to implement the `pubkey -> ipv6 addr` in pure Nix. Alternatively, a self-contained `pubkey -> ipv6 addr` utility could be created/extracted and used instead of pulling in all of cjdns for that purpose, but then you'd still have to contend with a stdenv build at eval time.

Might make sense to guard that logic with a conditional, so that only users who need that feature pay for the overhead. If it turns out nobody actually needs it, it could be outright removed.
