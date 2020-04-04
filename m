From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] python3Packages.pulumi-* init
Date: Sat, 04 Apr 2020 16:42:03 +0000
Message-ID: <84258.r387714756@nixpkgs.nixlore.dev>
In-Reply-To: <84258@nixpkgs.nixlore.dev>
References: <84258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84258#pullrequestreview-387714756
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks to me like checks are failing because none of the packages have `meta.platforms` set and are then trying to evaluate on `aarch64`, which pulumi doesn't appear to support. See: https://github.com/NixOS/nixpkgs/blob/c4f5f95d8d2d2d5864c7d11548d6ac659ca9fbda/pkgs/tools/admin/pulumi/default.nix#L29
