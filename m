From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.nautilus: apply interactive_search.patch (by Daniel Wyatt)
Date: Fri, 10 Jul 2015 08:09:06 +0000
Message-ID: <8704.c120282051@nixpkgs.nixlore.dev>
In-Reply-To: <8704@nixpkgs.nixlore.dev>
References: <8704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8704#issuecomment-120282051
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
packageOverrides = pkgs:  {
      gnome3 = pkgs.gnome3.overridePackages (self: super: {
        nautilus = super.nautilus.overrideDerivation (oldAttrs: {
          patches = oldAttrs.patches ++ [ ./patches/Interactive_search.patch ];
        });
      });
```
