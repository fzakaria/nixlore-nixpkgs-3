From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 15:09:12 +0000
Message-ID: <5194.c65802109@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65802109
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman The upstream `fonts.conf` is half-broken, actually. It includes `$HOME/.config/fontconfig/conf.d` but not `$HOME/.config/fontconfig/fonts.conf`. That's probably not a compelling reason to keep `includeUserConf` around, though. (It was never intended to affect loading user _fonts_, BTW.)
