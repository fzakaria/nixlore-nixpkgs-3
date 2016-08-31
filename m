From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Wed, 31 Aug 2016 18:41:07 +0000
Message-ID: <18102.c243860287@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243860287
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't fix the real problem: that `cargo.nix` uses `fetchgit`, which should never be used because it's not deterministic. (Thus, the hash will probably change randomly in the future.) Instead, it should use `fetchFromGitHub` which does provide a predictable result.
