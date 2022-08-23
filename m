From: "DylanRJohnston-FZ" <DylanRJohnston-FZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 23 Aug 2022 06:11:31 +0000
Message-ID: <44426.c1223594634@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1223594634
X-GitHub-Login: DylanRJohnston-FZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just encoutered this issue when trying to override the broken `pyopenssl` package on `aarch64-darwin` for the [`awscli2` package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/awscli2/default.nix).

As you can see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/awscli2/default.nix#L7:L19)
```nix
let
  py = python3.override {
    packageOverrides = self: super: {
      awscrt = super.awscrt.overridePythonAttrs (oldAttrs: rec {
        version = "0.13.11";
        src = self.fetchPypi {
          inherit (oldAttrs) pname;
          inherit version;
          sha256 = "sha256-Yx3I3RD57Nx6Cvm4moc5zmMbdsHeYiMghDfbQUor38E=";
        };
      });
    };
  };
```
It creates its own override of python3 meaning any of my attempts to mark `pyopenssl` is not broken and skip the test phase of `twisted` fail because the overrides are not composable.

Would the `awscli2` derivation need to be adjusted to make use of the `composeExtensions` method above?

Right now I've worked around it by forking the derivation entirely and then overlaying that instead. It really sucks that this is outside of the usually pleasant overlay system.
