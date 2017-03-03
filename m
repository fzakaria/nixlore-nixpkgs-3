From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Fri, 03 Mar 2017 18:23:19 +0000
Message-ID: <23130.c284030909@nixpkgs.nixlore.dev>
In-Reply-To: <23130@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#issuecomment-284030909
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig has found a more “functional” way to enable certain packages:
https://github.com/openlab-aux/vuizvui/blob/350b13fdbb02916aebceed6f115e0b0c38672d3d/modules/core/licensing.nix

It should be possible to adapt that to insecure packages, then they could be marked like this:

```
systemPackages = [
  …
  insecurePackages.somePkg
  ];
```

having the semantics of “build, even if the package is marked as insecure”.
