From: "DylanRJohnston-FZ" <DylanRJohnston-FZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 23 Aug 2022 06:33:33 +0000
Message-ID: <44426.c1223613633@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1223613633
X-GitHub-Login: DylanRJohnston-FZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you change the `awscli2` definition to use `overrideScope` instead it can now be properly overriden from an overlay.

```nix
# awscli2.nix
let
  pypkgs = python3.pkgs.overrideScope
    (self: prev: {
      awscrt = prev.awscrt.overridePythonAttrs (oldAttrs: rec {
        version = "0.13.11";
        src = self.fetchPypi {
          inherit (oldAttrs) pname;
          inherit version;
          sha256 = "sha256-Yx3I3RD57Nx6Cvm4moc5zmMbdsHeYiMghDfbQUor38E=";
        };
      });
    });
in
```

```nix
# overlay.nix
self: prev: {
  python3 = prev.python3 // {
    pkgs = prev.python3.pkgs.overrideScope (self: prev: {
      pyopenssl = prev.pyopenssl.overrideAttrs (_: { meta.broken = false; });
      twisted = prev.twisted.overridePythonAttrs (_: { doCheck = false; });
    });
  };
}
```

I don't currently see any examples in `nixpkgs` of using overrideScope with python packages, but it looks like it works.
