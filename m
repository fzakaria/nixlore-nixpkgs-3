From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Fri, 13 Mar 2020 15:03:24 +0000
Message-ID: <82462.c598763687@nixpkgs.nixlore.dev>
In-Reply-To: <82462@nixpkgs.nixlore.dev>
References: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462#issuecomment-598763687
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to add this to my config for wifi to work:

```
  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom="${regDom}"
  '';
  hardware.firmware = [ pkgs.wireless-regdb ];
```

where regDom is your 2 letter country code (US for the United States).
