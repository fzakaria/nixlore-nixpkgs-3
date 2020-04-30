From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 30 Apr 2020 12:41:58 +0000
Message-ID: <86376.c621809072@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-621809072
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if buildGoModules took a deps attribute?
```nix
# use `go vendor` like in this PR
buildGoModule rec {
  src = fetchFromGitHub { };
  deps = fetchGoVendor {
    inherit src;
    sha256 = "...";
  };
}
```
or:
```nix
# generate a vendor from pre-calculated deps using a tool like vgo2nix
buildGoModule {
  src = fetchFromGitHub {};
  deps = fetchGoDeps ./deps.nix;
}
```
or:
```nix
# use the __noChroot version
buildGoModule rec {
  src = fetchFromGitHub { };
  deps = fetchGoVendorImpure {
    inherit src;
  };
}
```
or:
```nix
# the vendor/ folder is shipped with the source, nothing to do
buildGoModule rec {
  src = fetchFromGitHub { };
}
```
The usage would be slightly more complicated but it would allow to compose the vendor code fetching method.
