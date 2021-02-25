From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.6.4 -> 3.6.5
Date: Thu, 25 Feb 2021 03:56:22 +0000
Message-ID: <77799.c785558220@nixpkgs.nixlore.dev>
In-Reply-To: <77799@nixpkgs.nixlore.dev>
References: <77799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77799#issuecomment-785558220
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a url changed because `flightgear` is failing on `stable` right now. I'll have to fix this so `stable` works again, and then I can validate if this PR breaks `flightgear` or not...

For reference, running `nix-shell -p flightgear` on `stable` right now:
```
trying https://downloads.sourceforge.net/flightgear/release-
2020.1/FlightGear-2020.1.2-data.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Tim
e     Time  Current
                                 Dload  Upload   Total   Spe
nt    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--
:-- --:--:--     0
100   381  100   381    0     0    915      0 --:--:-- --:--
:-- --:--:--   915
  0     0    0     0    0     0      0      0 --:--:-- --:--
:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download FlightGear_logo.png from any mirror
builder for '/nix/store/1v21afk3nyq0sdhr96ryzrxgdwv29760-Fli
ghtGear_logo.png.drv' failed with exit code 1
cannot build derivation '/nix/store/ag26w5rlv5n2srck69d03sc7
82hpz7l5-flightgear-2020.1.2.drv': 1 dependencies couldn't b
e built
error: build of '/nix/store/ag26w5rlv5n2srck69d03sc782hpz7l5
-flightgear-2020.1.2.drv' failed
```
