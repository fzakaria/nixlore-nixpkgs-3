From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add django-hijack and dependencies
Date: Tue, 01 Mar 2016 16:38:29 +0000
Message-ID: <12820.c190801218@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820#issuecomment-190801218
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh actually, I'm not sure I understand how I'm supposed to do "deep" overriding with your suggestion. If I remove all the makeOverridable nonsense and make all django dependencies references in `python-packages.nix` to `self.django` and override my packages something like:

```
  pkgsInner = pkgs.overridePackages (pkgsSelf: pkgsSuper: {
    postgresql = pkgsSuper.postgresql94;
    python27Packages = pkgsSuper.python27Packages.override {
      self = pkgsSuper.python27Packages // {
        django = pkgsSuper.python27Packages.django_1_8;
      };
      pkgs = pkgsSelf;
    };
    apacheHttpd = pkgsSuper.apacheHttpd_2_2.override { mpm = "worker"; };
  });
```

this is great - `django_hijack` will depend on django 1.8 - but `django_hijack`'s `django_compat` dependency will itself depend on django 1.7.
