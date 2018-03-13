From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 18:23:02 +0000
Message-ID: <36842.rc174237349@nixpkgs.nixlore.dev>
In-Reply-To: <36842.patch.5cc7509a4920@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev> <36842.patch.5cc7509a4920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#discussion_r174237349
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/lib/default.nix b/tests/lib/default.nix
> @@ -0,0 +1,62 @@
> +{ pkgs }:
> +rec {

Every part of this attribute will be the public testing API as soon as it gets merged and will have to be supported for probably all eternity.
Big -1 from me for the current exposed symbols, there needs to be a lot more consensus first, and new (non-internal) symbols should only be introduced with care and properly documented.
