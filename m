From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Wed, 29 Apr 2020 17:27:03 +0000
Message-ID: <86282.r402883344@nixpkgs.nixlore.dev>
In-Reply-To: <86282@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#pullrequestreview-402883344
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with @nlewo here.

@c00w reading your comment in #84826 I got the impression that you primarily argued about the traits of dependency-management in Go, but the original motivation why `buildGoModule` is discouraged isn't related to the Go-ecosystem itself. The problem is that we're actually "abusing" the concept of fixed-output derivations here: https://github.com/NixOS/nix/issues/2270

I acknowledge that Go is moving towards the module-based approach, but as long as packages have e.g. a `vendor/`-directory, I don't see a reason to switch and if we want to, we should rather consider adding at least an alternative implementation for modules first.
