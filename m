From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Thu, 19 Dec 2019 16:49:48 +0000
Message-ID: <75897.c567570294@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#issuecomment-567570294
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building with your patch did eliminate the issue, but I still can't see the the indicator in Wingpanel sweat_smile

I've patched wingpanel for purity, so wingpanel-with-indicators takes a `indicators` argument so you can configure it.

```
with import ./. {};

pantheon.wingpanel-with-indicators.override {
  indicators = [
    monitor
  ] ++ pantheon.wingpanelIndicators;
}
```

I specifically didn't want it so it reads indicators from `/run/current-system/sw/*` (it makes things harder).

But I haven't added a nixos interface to this because there was no package extra package in nixos that had an extra indicator. I should do this now :+1: .
