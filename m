From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mate.mate-themes: 3.22.20 -> 3.22.21
Date: Mon, 24 Feb 2020 08:15:32 +0000
Message-ID: <80925.r363214198@nixpkgs.nixlore.dev>
In-Reply-To: <80925@nixpkgs.nixlore.dev>
References: <80925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80925#pullrequestreview-363214198
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see there's some icon themes here
```
ContrastHigh  mate  mate-black
```

one of which`ContrastHigh` you generate an icon cache for.
You'll need to set `dontDropIconThemeCache = true;` so the gtk setup hook doesn't remove it.

Should we generate icon cache's for the other icon themes as well?
