From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift temperature.day and night are swapped
Date: Thu, 28 Feb 2019 00:37:16 +0000
Message-ID: <56333.c468088468@nixpkgs.nixlore.dev>
In-Reply-To: <56333@nixpkgs.nixlore.dev>
References: <56333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56333#issuecomment-468088468
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any issue with `{latitude,longitude}` or `temperature.{day,night}`.

`redshift -h`
```
...
  -b DAY:NIGHT  Screen brightness to apply (between 0.1 and 1.0)
...
  -l LAT:LON  Your current location
...
  -t DAY:NIGHT  Color temperature to set at daytime/night
...
```

`redshift.nix`
```
{ ... }:

{
  services.redshift = {
    enable = true;
    latitude = "4";
    longitude = "-2";

    brightness = {
      day = "1";
      night = "0.8";
    };

    temperature = {
      day = 6504;
      night = 2700;
    };
  };
}
```

`systemctl --user cat redshift`
```
...
ExecStart=/nix/store/r0xj05im4gs8sp9wm895mzn54wfmynqh-redshift-1.12/bin/redshift \
  -l 4:-2 \
  -t 6504:2700 \
  -b 1:0.8 \
...
```
