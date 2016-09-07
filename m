From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildGoPackage: move `goDeps` from `JSON` to `nix`
Date: Wed, 07 Sep 2016 14:27:28 +0000
Message-ID: <17254.c245297782@nixpkgs.nixlore.dev>
In-Reply-To: <17254@nixpkgs.nixlore.dev>
References: <17254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17254#issuecomment-245297782
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern here is the use of `fetchgit`, which should really never be used in Nixpkgs, because it's not deterministic. Any package that depends on it will fail to build randomly at some point in the future. OTOH, it looks like the Go infrastructure already uses `fetchgit` so this PR doesn't really make the situation worse.
