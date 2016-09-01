From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 17:21:11 +0000
Message-ID: <18194.c244149337@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244149337
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked darwin as an accepted platform for `gdal`, then had to do the same for `libgeotiff`, but then `nix-build -A pythonPackages.ansible2` is taking a very long time to complete (I will report back once it finishes either way). That said, I have no idea how to actually test that gdal and libgeotiff are working as expected, if they do compile.

The other question would be, why does hypothesis pull in Django? My understanding is that Hypothesis has no actual dependencies, but supports extra optional deps per the [upstream docs](https://hypothesis.readthedocs.io/en/latest/extras.html), in this case to support testing Django models.
