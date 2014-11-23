From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sun, 23 Nov 2014 19:11:18 +0000
Message-ID: <5078.c64130126@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-64130126
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages `rpud` and `CARramps` depend on the non-free NVidia drivers, which means we are not allowed to build (and distribute) them on the Hydra server. This is accomplished by setting the `meta.hydraPlatforms` attribute to `none` like so:

```
meta.hydraPlatforms = stdenv.lib.platforms.none;
```

I suppose this should be added in the overrides file?
