From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Tue, 24 Feb 2015 11:48:56 +0000
Message-ID: <6539.c75742924@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-75742924
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: I didn't realize we have so many non-delimited dates in versions. However, I think it's better to document what we _prefer_ there in future than to blindly cement the currently dominating style. For me personally it's harder to read.

IMHO:
- there shouldn't be too many packages where we provide **both** released and unreleased versions;
- I don't think it really matters where the source comes from, be it git, a prerelease tarball, etc.;
- A good version name slightly depends on upstream versioning conventions, but it's good to try to have meaningful linear ordering preserved, e.g. something like `1.4pre-${DATE}`. Reference for the comparison algorithm: http://nixos.org/nix/manual/#ssec-version-comparisons; note that we already have a special status for "pre" components.
