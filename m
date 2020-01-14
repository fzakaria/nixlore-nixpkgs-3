From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Tue, 14 Jan 2020 23:58:42 +0000
Message-ID: <77424.rc366635125@nixpkgs.nixlore.dev>
In-Reply-To: <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.patch.dd477091d736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r366635125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      });
> +    };
> +  };
> +in
> +
> +with py.pkgs;
> +
> +let

this can be removed if you do:
```
let
  py = python.override {
    packageOverrides = self: super: {
      pep8-naming = super.pep8-naming.overridePythonAttrs(oldAttrs: rec {
        version = "0.4.1";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "0nhf8p37y008shd4f21bkj5pizv8q0l8cpagyyb8gr059d6gvvaf";
        };
      });
    };
  };
  setoptconf = py.pkgs.callPackage ./setoptconf.nix { };
in

with py.pkgs;
....
```

let bindings are able to refer to other expressions declared in their scope.
