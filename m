From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit 2.0.0
Date: Wed, 16 Oct 2019 14:15:21 +0000
Message-ID: <71197.c542722786@nixpkgs.nixlore.dev>
In-Reply-To: <71197@nixpkgs.nixlore.dev>
References: <71197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71197#issuecomment-542722786
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deprecation of pythonPackages.vit

I'm not sure I follow, what does deprecation mean in the context of nixpkgs? I included `meta.broken = python.isPy2` to indicate that it only supports python 3, though I'm not sure if that's the canonical way to do so. `versionAtLeast python.version "3.5"` would also be a more precise way to express the version requirement.

To clarify the situation...
- The previous 1.3 perl package is `pkgs.vit`, and works fine though is a now abandaned branch.
- This PR introduces the 2.0 release as `python3Packages.vit` (and `pythonPackages.vit` though python 2 is unsupported)
- I'm not sure which decision to make for the top-level attr:
    1. Replace `pkgs.vit` and remove the old package.
    2. Introduce this as `pkgs.vit` and rename the old package to `pkgs.vit1` or `vit1_3`?
    3. Introduce this as `pkgs.vit2` and retain the previous one for now, or mark it deprecated, or...
