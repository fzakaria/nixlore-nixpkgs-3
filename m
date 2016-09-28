From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 07:29:32 +0000
Message-ID: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16.09, I'm using the newer wpa supplicant module for my wireless card:

``` nix
  networking.supplicant.wlp3s0 = {
    userControlled.enable = true;
    configFile.path = "/etc-persistent/wpa_supplicant.conf";
    configFile.writable = true;
  };
```

On resume from suspend, I always need to manually start `supplicant-wlp3s0.service`.

@ts468

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19029
