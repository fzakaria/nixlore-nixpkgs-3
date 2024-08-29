From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Thu, 29 Aug 2024 20:24:07 +0000
Message-ID: <68489.c2318897653@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2318897653
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there are a few issues with the `localtimed` module (ie. https://github.com/NixOS/nixpkgs/issues/329522) the main problem here and in the `automatic-timezoned` module is related to https://github.com/NixOS/nixpkgs/issues/321121.

Finding an alternative to MLS could take a while so for those looking for a workaround and willing to incur some costs associated with the Geolocation API, override `services.geoclue2.geoProviderUrl` with your own Google Maps API key like so:

```nix
services.geoclue2.geoProviderUrl = "https://www.googleapis.com/geolocation/v1/geolocate?key=YOUR_KEY"
```

edit: clarified that there are costs associated with using the Geolocation API
