From: "pf56" <pf56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove types.string
Date: Sun, 13 Aug 2023 10:35:22 +0000
Message-ID: <16750.c1676313429@nixpkgs.nixlore.dev>
In-Reply-To: <16750@nixpkgs.nixlore.dev>
References: <16750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16750#issuecomment-1676313429
X-GitHub-Login: pf56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RyzeNGrind I just ran into the same issue. In my case, I was unknowingly mixing nixos-unstable with the home-manager 23.05 release branch. Switching to home-managers master branch fixed it for me.

In any case, you can run `nixos-rebuild` with `--show-trace` (and possibly `--option eval-cache false`) to get an idea of what package is causing the issue.
