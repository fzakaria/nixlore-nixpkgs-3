From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: envForPackages (hs: with hs; [A B]) should contain all dependencies of A and B, but not A, B themselves
Date: Mon, 20 Feb 2017 18:40:58 +0000
Message-ID: <23023.c281153352@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023#issuecomment-281153352
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is unnecessary. Just override `mkDerivation` with `x : x` if you want to have access to the original attribute set.
