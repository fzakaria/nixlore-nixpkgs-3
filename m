From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gup and rename gfxmonk -> timbertson
Date: Tue, 12 Apr 2016 12:46:38 +0000
Message-ID: <14600.c208887197@nixpkgs.nixlore.dev>
In-Reply-To: <14600@nixpkgs.nixlore.dev>
References: <14600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14600#issuecomment-208887197
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I mostly use raw git fetching in my nix expressions from force of habit - because sometimes I like to fetch non-release commits or fetch from non-github locations during development. I shouldn't need to do that here though since it's in nixpkgs proper, it should only be dealing with released versions.

@nckx I actually tried to reduce duplication of this package by doing a `callPackage "${source}/nix" { ...}` to use the upstream nix expression directly, but it broke nix's builds when trying to get a list of packages without actually building anything. I'd still like to achieve that, if you have any ideas. It's a bit of a pain that I have to duplicate gup's nix expression in both gup and nixpkgs.
