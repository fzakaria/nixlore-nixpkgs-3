From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 22 May 2020 18:37:59 +0000
Message-ID: <86376.c632844855@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-632844855
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't make this work with my repo.

expression looks like this:
```
{ lib, buildGoModule, modSha256 ? null, maintainers, version ? "0.0.0-dev" }:

buildGoModule rec {
  pname = "repeater";
  inherit version;

  src = ../.;

  vendorSha256 = modSha256;

  subPackages = [ "cmd/repeater" ];

  meta = with lib; {
    [...]
  };
} 
```

And I don't have a `vendor` directory at the root of my module. Without the directory I get: `run 'go mod vendor' to sync, or use -mod=mod or -mod=readonly to ignore the vendor directory`. With it it builds just fine. The documentation states it would run `go mod vendor` on it's own. Yet it doesn't look like it's doing that.
