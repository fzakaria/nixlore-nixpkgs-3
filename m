From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Thu, 28 Mar 2019 18:51:02 +0000
Message-ID: <51344.c477726032@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-477726032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered such problems when testing [osmnx](https://github.com/gboeing/osmnx) for https://github.com/NixOS/nixpkgs/pull/57426. That package really wants to have a working graphical backend for matplotlib. And simply overriding with `enableTk = true;` doesn't work, as two other dependencies also depend on matplotlib, so you end up with something like

```nix
osmnx.override rec {
  matplotlib = super.matplotlib.override { enableTk = true; };
  descartes = super.descartes.override { inherit matplotlib; };
  geopandas = super.geopandas.override { inherit descartes; };
}
```

I think this PR is alright like this, the slight closure size increase is worth the reduced trouble for users. If there are no good objections, I'll merge this today.
