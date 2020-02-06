From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule seems to hang while trying to "build" mtail
Date: Thu, 06 Feb 2020 15:32:23 +0000
Message-ID: <79355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79355
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to switch mtail to using `buildGoModule` but it seems to hang. Possibly while fetching deps.

EDIT: I wonder if it's just very slow.

**To Reproduce**

change pkgs/servers/monitoring/mtail/default.nix to this:

```nix
{ lib, fetchFromGitHub, buildGoModule }:

buildGoModule rec {
  pname = "mtail";
  version = "3.0.0-rc34";
  goPackagePath = "github.com/google/mtail";

  src = fetchFromGitHub {
    owner = "google";
    repo = "mtail";
    rev = "7b4270cb6e8b6ed1f2febe48e370cb68d38681f9";
    sha256 = "0hrbv6dhiqwl1kyrjmwwplq5wig1yak0gql6w4cnac0060ba7r92";
  };

  modSha256 = "1111111111111111111111111111111111111111111111111111";
  subPackages = [ "cmd/mtail" ];

  preBuild = "go generate -x ./go/src/github.com/google/mtail/internal/vm/";

  buildFlagsArray = [
    "-ldflags=-X main.Version=${version}"
  ];

  meta = with lib; {
    license = licenses.asl20;
    homepage = "https://github.com/google/mtail";
    description = "Tool for extracting metrics from application logs";
  };
}
```

cd nixpkgs
nix-build -A mtail

I get:
```
[...]
go: finding golang.org/x/text v0.3.2
go: finding golang.org/x/time v0.0.0-20191024005414-555d28b269f0
go: finding golang.org/x/tools v0.0.0-20191211233649-dfebd2802ad3
go: finding golang.org/x/xerrors v0.0.0-20191204190536-9bdfabe68543
go: finding google.golang.org/api v0.14.0
go: finding google.golang.org/appengine v1.6.5
go: finding google.golang.org/genproto v0.0.0-20191206224255-0243a4be9c8f
go: finding google.golang.org/grpc v1.25.1
go: finding gopkg.in/alecthomas/kingpin.v2 v2.2.6
go: finding gopkg.in/check.v1 v1.0.0-20190902080502-41f04d3bba15
go: finding gopkg.in/errgo.v2 v2.1.0
go: finding gopkg.in/yaml.v2 v2.2.7
go: finding honnef.co/go/tools v0.0.1-2019.2.3
go: finding rsc.io/binaryregexp v0.2.0
```

and it hangs there.

**Expected behavior**

**Screenshots**

**Additional context**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2, nixos-hardware"`
 - channels(bbigras2): `"home-manager, nixos-19.09-19.09.1776.b926503738c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79355
