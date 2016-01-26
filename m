From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Tue, 26 Jan 2016 18:18:05 +0000
Message-ID: <10306.c175154188@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-175154188
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @grwlf,

what about doing:

```
  nixpkgs.config = {
    packageOverrides = pkgs : {

      xfce = pkgs.xfce // {

        thunar-build = pkgs.lib.overrideDerivation pkgs.xfce.thunar-build (a:{
          name = a.name + "-patched";
          prePatch = ''
            cp -pv ${./my-own-uca.xml.in} plugins/thunar-uca/uca.xml.in
          '';
        });
      };
    };
  };
```

the `thunar` package is no longer a built from source package but rather a combination of
`thunar-build` (which is the original built from sources package) and whatever plugins are
passed as `thunarPlugins` argument.

So the `lib.overrideDerivation` should work fine with `thunar-build` even though not the
recommended way to go.

As the `thunar` package is now a mere wrapper, doing `thunar.overrideDerivation` will
not work as your hack seem to require source code alterations.
