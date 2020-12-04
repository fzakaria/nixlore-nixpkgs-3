From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] perl: build deterministically
Date: Fri, 04 Dec 2020 16:00:43 +0000
Message-ID: <45064.c738864353@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064#issuecomment-738864353
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this PR against master in https://github.com/stigtsp/nixpkgs/commit/ebfa2534e97fb3e8150deed2618f0a862aae8af6, and did a build (with `--check`) of `perldevel` on two separate NixOS machines.

The both return:

$ nix-hash --type sha256 /nix/store/ysmbh64nhzjhjkvjh0cl5pv6ikc7njqk-perl-5.33.4
f8fc41bb8faafc5e644caf71d3ef18ca1cc103c424c9b254e4364fd225d78280

Both outputs give the same hash, appears to be reproducible.
