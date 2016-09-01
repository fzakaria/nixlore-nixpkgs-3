From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 18:16:34 +0000
Message-ID: <18194.c244165421@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244165421
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh a django_small will probably cause a lot of problems. Many django modules have django as `propagatedBuildInput`, therefore someone cannot have both those modules and `django_small` without also pulling `django`. This is why I dropped the `django_gis` variant since it was not usable as is. Splitting django would also be a lot of troubles I guess.

I’m perfectly fine with dropping optional dependencies for hypotethis, but I’ll run that locally to check that we do not break too much things.
