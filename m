From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyplot not working in ipython
Date: Mon, 17 Feb 2020 22:40:23 +0000
Message-ID: <80147.c587180696@nixpkgs.nixlore.dev>
In-Reply-To: <80147@nixpkgs.nixlore.dev>
References: <80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80147#issuecomment-587180696
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely enough, I'm getting the exact same problem in standard CPython interpreter, so it's probably not an issue in ipython.

> How did you bring python and ipython in your environment?

```
let
    python' = python3.override {
      packageOverrides = self: super: {
        matplotlib = super.matplotlib.override { enableQt = true; };
      };
    };
in python'.withPackages (p: [ p.matplotlib ]);
```

Here I'm on nixos 20.03 (ceb90b08ef8430ab472e97746642961d3aad30be).
