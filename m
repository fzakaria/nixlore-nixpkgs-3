From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUstep packages for NixOS
Date: Tue, 02 Dec 2014 08:50:00 +0000
Message-ID: <5197.c65199164@nixpkgs.nixlore.dev>
In-Reply-To: <5197@nixpkgs.nixlore.dev>
References: <5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5197#issuecomment-65199164
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts:
1. Why do `make` in installPhase rather than buildPhase?
2. Do not use buildPhase or installPhase, rather use `makeFlags` and `installFlags`

Rather than defining `GNUSTEP_env` everytime, I suggest you to create a separate derivation for this thing and use a setup-hook.sh. Then, use this derivation as buildInputs for any of the gnustep components which will automatically set `makeFlags` and `installFlags`.

Therefore all of your gnustep packages will look like any other package in nixpkgs, with `buildInputs = [ ... GNUSTEP_env ... ]`

As an example of `setup-hook.sh` look into cmake. In particular, you also want to `inherit GNUSTEP_env;` in your packages, other than adding it as `buildInputs`. So that it can be used to compose the make flags.
