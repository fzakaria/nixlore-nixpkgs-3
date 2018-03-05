From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Mon, 05 Mar 2018 05:29:23 +0000
Message-ID: <26561.c370313857@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-370313857
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this while overriding `enableLibraryProfiling` via `mkDerivation`.  It sounds like *all* uses of `haskellPackages.override` need to use the function version of `override` with `composeExtensions`.

Are there any other options?  I'm trying to write some generic Nix code and don't want to force my users to rewrite their code to use them more verbose version of `override`.  But if I don't, their use of `override` shadows mine.

An overlay-like feature would be much nicer.
