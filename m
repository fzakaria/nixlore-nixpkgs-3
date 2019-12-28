From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.tox is broken
Date: Sat, 28 Dec 2019 14:39:45 +0000
Message-ID: <76150.c569422526@nixpkgs.nixlore.dev>
In-Reply-To: <76150@nixpkgs.nixlore.dev>
References: <76150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76150#issuecomment-569422526
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that can't update their home-manager configuration because of this, you can temporarily add the following snippet into your `~/.config/nixpkgs/config.nix` as a workaround:
```
{
  packageOverrides = pkgs: {
    python3 = pkgs.python3.override {
      packageOverrides = self: super:
      let
        importlib-metadata = super.importlib-metadata.overridePythonAttrs(old: rec {
          version = "1.3.0";
          src =  super.fetchPypi {
            pname = "importlib_metadata";
            inherit version;
            sha256 = "0ibvvqajphwdclbr236gikvyja0ynvqjlix38kvsabgrf0jqafh7";
          };
        });
      in {
        tox = super.tox.overridePythonAttrs(old: rec {
          catchConflicts = false;
          buildInputs = old.buildInputs ++ [ importlib-metadata ];
        });
      };
    };
  };
}
```
