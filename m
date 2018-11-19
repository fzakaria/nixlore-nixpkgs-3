From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cleanup of dead packages after Gna.org closure
Date: Mon, 19 Nov 2018 09:21:30 +0000
Message-ID: <50614.c439824424@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614#issuecomment-439824424
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b, we package every package on Hackage. So we won't drop `power-eval` even if it no longer builds. What should be done is to replace the reference to `pkgs.poker-eval` in `pkgs/development/haskell-modules/hackage-packages.nix` by `null` to avoid evaluation errors.
