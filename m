From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request - Wireless Regulatory Domain
Date: Tue, 12 Apr 2022 18:07:36 +0000
Message-ID: <25378.c1097034289@nixpkgs.nixlore.dev>
In-Reply-To: <25378@nixpkgs.nixlore.dev>
References: <25378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25378#issuecomment-1097034289
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Database can be enabled with
```
  hardware.wirelessRegulatoryDatabase = true;
```
Choosing regdom needs to typically be done in
```
boot.extraModprobeConfig
```
For example
```
  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom="SE"
  '';
```
