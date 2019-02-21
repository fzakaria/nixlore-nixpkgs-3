From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Thu, 21 Feb 2019 16:39:15 +0000
Message-ID: <56119.c466070775@nixpkgs.nixlore.dev>
In-Reply-To: <56119@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#issuecomment-466070775
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like `res` because it's such a global solution to a local problem: nothing else that doesn't need it should be confused by some big extra fix point.

It doesn't sound that local to me. It sounds like anything using an override (or even aliases) within all-packages.nix could run into this problem. @danbst would work okay, but this would be a lot of recs introduced to support all of the override cases.

My ideal solution would be to move all of these overrides to ```pkgs/top-level/overrides.nix``` and make that a proper overlay. I had a PR to do this but I can't find it right now (and it's probably out of date). I think there were some objections to that though. res is basically doing the same thing for us though.

Otherwise, maybe we should just move back to using callPackage multiple times? I prefer using override because it makes it more clear what the "true" package is but we don't want to have this kind of thing broken...
