From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 25 Jan 2016 17:45:15 +0000
Message-ID: <10306.c174599778@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-174599778
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! It turns out that this change breaks my own config-level hack where I replaced uca.xml.in with a patched version of this file. The patched uca.xml.in contains various customized menu entries for various file types. Here is how it looks.

```
  nixpkgs.config = {
    packageOverrides = pkgs : {

      xfce = pkgs.xfce // {

        thunar = pkgs.lib.overrideDerivation pkgs.xfce.thunar (a:{
          name = a.name + "-patched";
          prePatch = ''
            cp -pv ${./my-own-uca.xml.in} plugins/thunar-uca/uca.xml.in
          '';
        });
      };
    };
  };
```

Now Nix doesn't accept this snippet with an error saying `error: attribute ‘override’ missing, at /home/grwlf/proj/nixcfg/nixpkgs/nixos/modules/services/x11/desktop-managers/xfce.nix:60:9`

The source of confusion is the following line from xfce.nix:

```
    environment.systemPackages =
      [ ...
       (pkgs.xfce.thunar.override { thunarPlugins = cfg.thunarPlugins; })
       ...]

```

Is it true that my call to `overrideDerivation` breaks `override` attribute? Is it possible to counter it?

Could you please advice me on how to adapt this hack to `xfce.thunarPlugins` settings? Ideally, I'd like to apply my hack to thunar-uca plugin instead of writing my own brand new plugin, but how should I do it now?
