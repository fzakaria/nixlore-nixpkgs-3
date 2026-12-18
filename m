From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frama-c: 33.0 -> 34.0, and add plugins
Date: Fri, 18 Dec 2026 09:35:33 +0000
Message-ID: <603834.c7836439588@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834#issuecomment-7836439588
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem with `withPlugins` including the provers is that modifying that list implies a rebuild of the GUI, which shouldn't be needed. The GUI only depends on Frama-C and its plugin list. We could maybe add a `withProvers` passthru to frama-c, frama-c-with-plugins, and frama-c-gui, but that doesn't seem elegant:
```nix
packages = let
  fc = frama-c.withPlugins [
    frama-c-metacsl
  ];
  provers = [
    alt-ergo
  ];
in [
  (fc.withProvers provers)
  (fc.gui.withProvers provers)
];
```
Does anyone have a better solution?
