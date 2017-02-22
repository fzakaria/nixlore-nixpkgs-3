From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:17:14 +0000
Message-ID: <22764.rc102600493@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc102570766@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc102570766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102600493
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/default.nix b/lib/tests/modules/default.nix
> @@ -1,4 +1,4 @@
> -{ lib ? import <nixpkgs/lib>, modules ? [] }:
> +{ lib ? import ../.., modules ? [] }:

I think this is a legacy of when I created the test suite, to check against old tree of Nixpkgs, with `-I nixpkgs=...`.

Nothing to worry about today.
