From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Fri, 18 Dec 2015 20:01:16 +0000
Message-ID: <11750.c165885365@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165885365
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> most of those seem to derive from Mozilla's nss

I think it may actually be due to the inclusion of git, which seems to need Perl stuff and certificates; I think the latter is where we get nss.

> Generated things do `fetchgit` where `fetchFromGitHub` is possible, which is considerably slower.

In the past, I've had a lot of trouble hashing things for `fetchFromGitHub` because there is no `nix-prefetch-from-github`. I will look into this again, because it seems to hurt us in two places (download speed and closure size).
