From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Thu, 14 Apr 2016 04:51:49 +0000
Message-ID: <14144.c209760264@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-209760264
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, it must be something else. I fixed my script to `nix-build --pure` but still can't reproduce the failures--they succeed whether or not I add `pkgs.which` to `packagesWithNativeBuildInputs`. Tried removing existing entries though, and that does break existing packages as expected. EDIT: also, there's a function named `which` in R that lists which elements of a vector are TRUE when cast to boolean, so that's probably what it means in the error messages.
