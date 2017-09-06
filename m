From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: fix darwin build
Date: Wed, 06 Sep 2017 18:02:26 +0000
Message-ID: <29044.c327565642@nixpkgs.nixlore.dev>
In-Reply-To: <29044@nixpkgs.nixlore.dev>
References: <29044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29044#issuecomment-327565642
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative is to refactor along these lines
```nix
let  # ignore, for syntax hl
binDists = {
  platform_foo = { /* ... */ };
  /* ... */
};

actual = binDists."${stdenv.system}" or (throw ("unsupported platform: ${stdenv.platform}"));

/* ... */
meta.platforms = attrNames binDists;
```

This way, `binDists` is the single source of truth for supported archs.
