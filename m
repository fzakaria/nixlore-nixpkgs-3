From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 14:37:14 +0000
Message-ID: <21345.c268811994@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268811994
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, and even better: we can get rid of `wrapPackages` completely! In pseudo-code:

```
kdeWrapper pkgs =
  let targets = concatMap (p: p.targets) pkgs;
      paths = concatMap (p: p.paths) pkgs;
  in stdenv.mkDerivation {
    ...
    passthru = { inherit targets paths; };
  };
```

This way you can re-wrap packages endlessly:

`kdeWrapper [(kdeWrapper [a]) (kdeWrapper [b])] = kdeWrapper [a b]`
