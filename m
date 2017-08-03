From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: Fix for missing zeroconf module
Date: Thu, 03 Aug 2017 12:21:28 +0000
Message-ID: <27885.c319953290@nixpkgs.nixlore.dev>
In-Reply-To: <27885@nixpkgs.nixlore.dev>
References: <27885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27885#issuecomment-319953290
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg:
```
overriddenPackage = cfg.package.override (optionalAttrs hasZeroconf { zeroconfSupport = true; });
```

So this is fine, the other issue @danielfullmer mentions can be fixed in another PR
