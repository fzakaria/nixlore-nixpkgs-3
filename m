From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Mon, 11 Nov 2019 22:28:20 +0000
Message-ID: <73158.c552645864@nixpkgs.nixlore.dev>
In-Reply-To: <73158@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#issuecomment-552645864
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test the package again after making the changes and report what testing you have done. (The examples in the README seem reasonable)

Before every commit I have checked runing the following:
```
[nix-shell:~/tmp/nixpkgs]$ python
Python 3.7.5 (default, Oct 14 2019, 23:08:55) 
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from geopy.geocoders import Nominatim
>>> geolocator = Nominatim(user_agent="specify_your_app_name_here")
>>> location = geolocator.geocode("Paris")
>>> print((location.latitude, location.longitude))
(48.8566101, 2.3514992)
```
