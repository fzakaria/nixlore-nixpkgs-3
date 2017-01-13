From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Fri, 13 Jan 2017 13:37:36 +0000
Message-ID: <21424.c272444435@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-272444435
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: using nixpkgs master at e2be232c65432d8e543be80b1ba67756c389ab10 works fine.
```
let
  pkgs = import <nixpkgs> {};
  unstable = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "e2be232c65432d8e543be80b1ba67756c389ab10";
    sha256 = "1dz3wlbz97pk0csjdzy2zlz9hsjdrd96yb5x7v33ksv7hyl9c7ld";
  }) {};
in
{
  hydra =
    { config, pkgs, ... }:
    { deployment.targetEnv = "virtualbox";
      deployment.virtualbox.memorySize = 1024;

      networking.firewall.enable = true;
      networking.firewall.allowedTCPPorts = [ 22 3000 ];


      services = {
        hydra = {
          package = unstable.hydra;
        };
      };
    };
}
```
