From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats-format: Unbreak by disabling manpage generation
Date: Tue, 10 Mar 2020 10:03:17 +0000
Message-ID: <82226.rc390206131@nixpkgs.nixlore.dev>
In-Reply-To: <82226.rc390183269@nixpkgs.nixlore.dev>
References: <82226@nixpkgs.nixlore.dev> <82226.rc390183269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82226#discussion_r390206131
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/ats-format.patch b/pkgs/development/haskell-modules/patches/ats-format.patch
> @@ -0,0 +1,21 @@
> +diff --git a/Setup.hs b/Setup.hs

It tries to write manpages and shell profiles to `$HOME`, which doesn't exist. I could set `$HOME` to `/tmp` but I think it's too hacky.
I think I'll add a cabal flag and submit a PR to the upstream then.
