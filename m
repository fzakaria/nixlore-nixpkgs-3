From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Fri, 20 Dec 2019 11:00:13 +0000
Message-ID: <75897.c567885885@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#issuecomment-567885885
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've patched wingpanel for purity, so wingpanel-with-indicators takes a `indicators` argument so you can configure it.
> 
> ```
> with import ./. {};
> 
> pantheon.wingpanel-with-indicators.override {
>   indicators = [
>     monitor
>   ] ++ pantheon.wingpanelIndicators;
> }
> ```
> 
> I specifically didn't want it so it reads indicators from `/run/current-system/sw/*` (it makes things harder).
> 
> But I haven't added a nixos interface to this because there was no package extra package in nixos that had an extra indicator. I should do this now +1 .

Okay so, if I understood correctly, it is the responsibility of the user to override his wingpanel if he wants the indicator ?
