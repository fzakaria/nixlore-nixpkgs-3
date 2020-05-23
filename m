From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: Remove bootstrap python from closure
Date: Sat, 23 May 2020 15:32:13 +0000
Message-ID: <88454.c633077053@nixpkgs.nixlore.dev>
In-Reply-To: <88454@nixpkgs.nixlore.dev>
References: <88454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88454#issuecomment-633077053
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that all these shebangs *are* patched correctly using the CPython derivations, and indeed it goes out of its way to achieve this:

```nix
{
  # ...

  preFixup = stdenv.lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
    # Ensure patch-shebangs uses shebangs of host interpreter.
    export PATH=${stdenv.lib.makeBinPath [ "$out" bash ]}:$PATH
  '';

  # ...
}
```

I personally think that leaving unpatched dangling shebang references in an installed package is unfortunate, but it's true that people aren't terribly likely to run these. The `pypy -m` solution also won't work for running the `cgi.py` test CGI script, though that's even more marginal.
