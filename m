From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sun, 23 Nov 2014 19:35:48 +0000
Message-ID: <5078.c64131004@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-64131004
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the reason for splitting the package definitions into 6 different files: `packagesWithNativeBuildInputs.nix`, `packagesWithBuildInputs.nix`, `packagesRequireingX.nix`, `packagesToSkipTests.nix`, `cran-packages.nix`, and `sources.nix`! That doesn't seem like a structure that's particularly easy to navigate. When I -- as a maintainer -- want to edit the package `Brobdingnag`, then I may not know whether it requires X or not, etc., so I'll end up having to grep through all those files just to figure out where the expression is defined. IMHO, having two files -- the generated `cran-packages.nix` and the manually edited `default-overrides.nix` -- would be just fine. Additional structure feels a little over the top.
