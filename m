From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eclipse: modularized buildEclipse
Date: Wed, 16 Dec 2015 21:45:58 +0000
Message-ID: <10852.c165259095@nixpkgs.nixlore.dev>
In-Reply-To: <10852@nixpkgs.nixlore.dev>
References: <10852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10852#issuecomment-165259095
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is nice. Like @edolstra said I think it's nice to avoid the camel case, at least in file names so please change `buildEclipse.nix` to `build-eclipse.nix` or `eclipse-builder.nix`. Also, if the point is to modularize, wouldn't it also make sense to make the `buildEclipse` variable an actual attribute in the `eclipses` set so that you could refer to it using `eclipses.buildEclipse`?

About `eclipse-platform` I've been meaning to add 4.5.1 and have something like

``` nix
{
  eclipse-platform-4_5 = …;
  eclipse-platform-4_5_1 = …;
  eclipse-platform = eclipse-platform-4_5_1;
}
```

that is `eclipse-platform` remains and will always point to the latest version of the platform. I've actually been running Eclipse Platform for quite some time and it's quite nice so really should go into Nixpkgs at some point.
