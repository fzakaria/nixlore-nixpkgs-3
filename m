From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: <nixpkgs-overlays> unusable in NixOS but still causes errors
Date: Sun, 16 Apr 2017 15:59:12 +0000
Message-ID: <24907.c294359121@nixpkgs.nixlore.dev>
In-Reply-To: <24907@nixpkgs.nixlore.dev>
References: <24907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24907#issuecomment-294359121
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm. Well, two things to consider are
1) nixos-rebuild respects `<nixpkgs>` and `<nixos-config>` in the NIX_PATH of the root user, so it's weirdly inconsistent that it doesn't respect `<nixpkgs-overlays>`. There already isn't a single source of truth, there are at least two (namely, `<nixpkgs>` and `<nixos-config>`).
2) if nixos-rebuild does not respect `<nixpkgs-overlays>`, then the files contained in it should be ignored entirely during evaluation. The current state, as I described, is that placing an invalid overlay in the `<nixpkgs-overlays>` location triggers an evaluation error.
