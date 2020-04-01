From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clight module doesn't assert latitude and longitude are set
Date: Wed, 01 Apr 2020 05:37:42 +0000
Message-ID: <83923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83923
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
We have the following code in the clight module:
```
// (optionalAttrs (config.location.provider == "manual") {
      latitude = mkDefault config.location.latitude;
      longitude = mkDefault config.location.longitude;
    });
```

`location.provider`  defaults to `manual`, but `longitude` and `latitude` don't have default values. So if you do `services.clight.enable` without any other configuration it will fail to evaluate because the option is used but it isn't set.

To solve this we need to assert this in the `clight` module, and we should also mention this in the clight option description.

cc @eadwu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83923
