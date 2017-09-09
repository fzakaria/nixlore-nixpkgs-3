From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Sat, 09 Sep 2017 02:51:26 +0000
Message-ID: <28643.c328249713@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-328249713
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed `openbrf` and `python.pkgs.xgboost`. Warning: the latter was because GFortran wasn't kept in sync with `gcc` so we used GFortran 5 and GCC 6. I've defaulted `gfortran = gfortran6` now; tried to build `R` and `python.pkgs.xgboost` with it and it works. Still, I'll keep in check what Hydra says about anything GFortran 6 breaks.
