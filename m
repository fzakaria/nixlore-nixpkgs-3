From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Mon, 14 Jan 2019 18:58:28 +0000
Message-ID: <41147.c454120237@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454120237
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking that eventually we want all url fetches to be done by Nix itself, instead of the curl cmdline. We still need to support some features of the curl solution, so until those are implemented in Nix, curl will need to be used as fallback. This PR was a first step towards gradually migrating all url fetches to Nix.

If 1 curl fetch spoils your build, it is because it is using features not supported by Nix. Explicit usage of builtins would be cool, but a lot of helperfunctions are already referring to the nixpkgs fetchurl.

This PR isn't intended to be a really good and clean solution, but just a way to migrate over to full builtins.fetchurl coverage.

As for the download progress (correct me if I'm wrong, because I haven't tried this is a while), it reports downloads using Nix fetchurl differently than using curl. Currently fetches mostly reported as builds, whereas fetches for Nix files and the lines are reported as downloads. It would be nice to have all fetches be reported the same. This PR isn't a full solution for that, but it is a step toward that goal.

That said, I was only making this PR because of frustration regarding half-functioning netrc file for Nix and thereby the inability to fetch private files needed to set up company environments. This is one of the points blocking potential adoption at my workplace. I cannot 'sell' Nix if it doesn't have a consistent answer for fetching private files.
