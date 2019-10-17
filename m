From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nssTools seems to be the same package as nss
Date: Thu, 17 Oct 2019 21:09:13 +0000
Message-ID: <71267.c543362889@nixpkgs.nixlore.dev>
In-Reply-To: <71267@nixpkgs.nixlore.dev>
References: <71267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71267#issuecomment-543362889
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be my confusion with how `nix-env` works with multi-output derivations.  If I do `nix-env -iA nixos.nss.tools` I install a store path which corresponds to the `$out` path, not the `$tools` path; but if I manually build `nss` myself, I can find an nss-tools install path and directly install that with nix-env.  This way I can get `certutil` onto the command line.

Closing as the issue isn't what I thought it was (even though there's still something horribly surprising here).
