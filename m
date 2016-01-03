From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldr: init at 1.0
Date: Sun, 03 Jan 2016 22:47:32 +0000
Message-ID: <12118.c168549191@nixpkgs.nixlore.dev>
In-Reply-To: <12118@nixpkgs.nixlore.dev>
References: <12118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12118#issuecomment-168549191
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A string, since one can have versions like `1.3-rc7-rev16`.

Duplicating it is also a recipe for confusion later on, so don't do that (also in `src`). My preferred method: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/graphics/swingsane/default.nix.

Then just add `inherit version` to `meta` and it's always correct.
