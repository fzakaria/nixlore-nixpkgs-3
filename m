From: "plchldr" <plchldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 forces "breeze" theme for SDDM
Date: Fri, 19 Jan 2018 16:17:31 +0000
Message-ID: <34027.c359013864@nixpkgs.nixlore.dev>
In-Reply-To: <34027@nixpkgs.nixlore.dev>
References: <34027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34027#issuecomment-359013864
X-GitHub-Login: plchldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether it's clear, but all [mkDefault](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L486) does is tagging the value with a lower priority than default. So if you want to stay on stable, an easy workaround would be using [mkForce](https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L487) to increase the priority of your theme.
