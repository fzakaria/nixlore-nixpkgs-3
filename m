From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: switch to Meson build and update deps
Date: Mon, 24 Feb 2020 15:50:26 +0000
Message-ID: <80293.c590396297@nixpkgs.nixlore.dev>
In-Reply-To: <80293@nixpkgs.nixlore.dev>
References: <80293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80293#issuecomment-590396297
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could disable `pciutils` for non-X86 architectures, which works around the issue, but disables too much:

```nix
{
  mesonFlags = [
    (lib.optional (!stdenv.isi686 && !stdenv.isx86_64) "-Dpciutils=false")
  ];
}
```

That said, it's probably better to invest effort into fixing this upstream.
