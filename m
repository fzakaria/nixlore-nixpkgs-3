From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stdenv.isStatic` to check whether we're creating a static build?
Date: Thu, 02 Apr 2020 19:21:16 +0000
Message-ID: <83664.c608055680@nixpkgs.nixlore.dev>
In-Reply-To: <83664@nixpkgs.nixlore.dev>
References: <83664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83664#issuecomment-608055680
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can always pass in some sort of isStatic / buildStatic / enableStatic argument in the package function, of course this requires maintaining it at two places, as the overlay has to know about it as well.

Perhaps it could be useful in certain situations though. In an ideal world all of these packages and their build systems would have uniform `--enable/disable-static` and `--enable/disable-shared` switches. Obviously the tons of overrides in static.nix shows we are a long way off for that.

I'm not sure if I exactly like "isStatic". Probably a better name is `isStaticLibraries` and `isStaticBinaries` for each of the stdenv adapters.
