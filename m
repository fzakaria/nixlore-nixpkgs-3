From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 20:17:12 +0000
Message-ID: <51797.c445957360@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445957360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [default argument](https://github.com/NixOS/nixpkgs/pull/51797/files#diff-e29cca50467118cb72b2d2c8f97cd7caR26) is still based on `NIX_PATH`, so this is a breaking change for those who want purity in NixOS configurations.
I'd prefer that this mechanism does not introduce impurity by default. This is achievable through NixOS configuration by making NixOS evaluate configuration twice as mentioned, once for determining lib using a fixed lib and once more for the final configuration. I'd like to hear someone else's opinion on this.

If the impurity by default remains, it should be added to the release notes and this PR should include fixes for `pkgs.nixos`, `pkgs.nixosTest` and probably `pkgs.nixosTests`. Those should remain pure and do not need an override mechanism for `lib` because these can and should use `pkgs.lib` which can be overridden by a 'normal' Nixpkgs overlay. (Although they may not use that yet. I haven't checked)
