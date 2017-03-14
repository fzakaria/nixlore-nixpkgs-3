From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XMonad extraPackages - value is a list while a set was expected,
Date: Tue, 14 Mar 2017 16:47:53 +0000
Message-ID: <23869.c286484393@nixpkgs.nixlore.dev>
In-Reply-To: <23869@nixpkgs.nixlore.dev>
References: <23869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23869#issuecomment-286484393
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiousity does the error go away and/or change if you write something like

```
windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
    extraPackages = haskellPackages: {
      inherit (haskellPackages) xmobar;
    };
  };
```

?
