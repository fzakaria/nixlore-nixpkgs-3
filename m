From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Tue, 19 Aug 2025 09:51:43 +0000
Message-ID: <68489.c3200047267@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-3200047267
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The below configuration has been working for me for a while now. I haven't tested whether enabling the demo agent and configuring the geo provider url fixes the issues with localtimed.

```nix
services = {
    automatic-timezoned.enable = true;
    geoclue2 = {
        enableDemoAgent = lib.mkForce true; # see: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1484030107
        geoProviderUrl = "https://beacondb.net/v1/geolocate";
    };
};
```
