From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg down
Date: Wed, 01 Apr 2020 07:18:54 +0000
Message-ID: <83929.c607078723@nixpkgs.nixlore.dev>
In-Reply-To: <83929@nixpkgs.nixlore.dev>
References: <83929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83929#issuecomment-607078723
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, the other offending line is in locale.nix:
```
    services.geoclue2.enable = mkIf (lcfg.provider == "geoclue2") true;
```
I think that's setting to enable, which then causes the geoclue2 to reset the provider to geoclue, which then causes infinite recursion.
