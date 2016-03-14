From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove Python packages from `all-packages.nix`
Date: Mon, 14 Mar 2016 23:17:07 +0000
Message-ID: <13902.c196560684@nixpkgs.nixlore.dev>
In-Reply-To: <13902@nixpkgs.nixlore.dev>
References: <13902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13902#issuecomment-196560684
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm removing all top level Python libraries, see WIP b5240cf
cc @domenkozar @garbas @risicle @DamienCassou 

Still an open question is now how to pass the required libraries to expressions.

a) with `inherit` in `all-packages.nix`

```
anki = callPackage ../games/anki {
  inherit (pythonPackages) pyqt4;
 };
```

b) by passing the attribute set `pythonPackages`.

Typically we try to specify exact inputs as done in. In the case of Python packages it can make sense to pass instead the attribute set in order to reduce the risk of incompatible interpreter versions.
