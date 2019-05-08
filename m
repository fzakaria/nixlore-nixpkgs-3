From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran: many versions
Date: Wed, 08 May 2019 09:22:44 +0000
Message-ID: <61130.c490414855@nixpkgs.nixlore.dev>
In-Reply-To: <61130@nixpkgs.nixlore.dev>
References: <61130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61130#issuecomment-490414855
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know how it came along that we have all the gfortran versions in the standard package set. Looking at `pkgs/top-level/all-packages.nix` it seems that they are set up in lock step with the gcc versions. Unless someone provides a reason that they are really needed to compile legacy code I am in favor of removing old versions. All packages that are in nixpkgs use the default version of gfortran (and seem to work fine with it). I would recommend removing at least versions 4.8, 4.9, 5 from the build set.
