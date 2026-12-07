From: "pisemsky" <pisemsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: 2.2.7.5 -> 2.5.18
Date: Mon, 07 Dec 2026 18:09:52 +0000
Message-ID: <593383.c7491515041@nixpkgs.nixlore.dev>
In-Reply-To: <593383@nixpkgs.nixlore.dev>
References: <593383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593383#issuecomment-7491515041
X-GitHub-Login: pisemsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207180952.v_A6_mZNF5vPff3u_aCPCJmZbVXecs6_1F-lZx7K0Co@z>

> The package also provides the GeoIP and GeoSite data files through the v2ray-geoip and v2ray-domain-list-community dependencies.

Hi, @pouya-abbassi!

I noticed that you also packaged iran-v2ray-rules, and nixpkgs already has chinese v2ray-rules-dat, and for my location I defined a similar package from https://github.com/runetfreedom/russia-v2ray-rules-dat and used it like this:

```
  systemd.services.v2raya.environment.V2RAYA_V2RAY_ASSETSDIR = "${pkgs.callPackage ./russia-v2ray-rules-dat.nix { }}/share/v2ray";
```

So maybe instead of hardcoding two dependencies, it would be better to make an option like `rulesPackage`, which accepts such packages, defaulting to v2ray-rules-dat?
