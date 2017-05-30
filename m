From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Tue, 30 May 2017 09:11:37 +0000
Message-ID: <25898.c304820105@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-304820105
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo perhaps I should have been more clear then. Its not ok to add additional versions of packages to `python-packages.nix`, however, in your expression, you can override `python-packages.nix` and provide custom versions. E.g.

```
let
  mypython = python.pkgs.override {
    packageOverrides = self: super: {
      requests = super.buildPythonPackage {
        ...
      }; 
     };
  };
in ...
```
Then, `mypython.pkgs` uses the new `requests` for both direct and transitive dependencies.
