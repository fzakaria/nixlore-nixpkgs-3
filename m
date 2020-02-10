From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Mon, 10 Feb 2020 14:41:26 +0000
Message-ID: <77347.c584154631@nixpkgs.nixlore.dev>
In-Reply-To: <77347@nixpkgs.nixlore.dev>
References: <77347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347#issuecomment-584154631
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could please just show me an example of an override for the urxvt perhaps with bidi as a plugin so I could easily verify that it works and all?

Installing bidi should simply be:
```
rxvt-unicode.override { configure = { availablePlugins, ... }: {
    plugins = [ availablePlugins.bidi ];
  }
}
```
