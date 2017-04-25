From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoPackage doesn't skip testdata/
Date: Tue, 25 Apr 2017 17:17:27 +0000
Message-ID: <25213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25213
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There's a bunch of `.go` files in `github.com/golang/dep/cmd/dep/testdata` that shouldn't be compiled, because `go install github.com/golang/dep/...` skips them and `go get github.com/golang/dep/...` doesn't fetch their dependencies.

I feel like the following should build `dep`, without having to specify `subPackages` or listing the dependencies for the test data, because those are the repos fetched by `go get`, and `go install ./...` in the `dep` checkout does the right thing, but it doesn't because it tries to compile the test data with missing dependencies:

```nix
{ buildGoPackage, fetchFromGitHub }:

buildGoPackage rec {
  name = "dep-${version}";
  version = "2017-04-24";

  goPackagePath = "github.com/golang/dep";
  src = fetchFromGitHub {
    owner = "golang";
    repo = "dep";
    rev = "54b423570bb22a8eb3dba76d7d2f369dcbf3e0ef";
    sha256 = "12ck853hzz4ffa81bira0lcp436b6rdhpq997ag73nxidrwpxscp";
  };
  extraSrcs = [
    {
      goPackagePath = "github.com/davecgh/go-spew";
      src = fetchFromGitHub {
        owner = "golang";
        repo = "dep";
        rev = "54b423570bb22a8eb3dba76d7d2f369dcbf3e0ef";
        sha256 = "12ck853hzz4ffa81bira0lcp436b6rdhpq997ag73nxidrwpxscp";
      };
    }
  ];
}
```

### Steps to reproduce

Try to build the above nix expression.

### Technical details

I think the builder should use `go list ./...` output to determine which packages to build, `go list` does the right thing here.

I'm not sure if `buildGoPackage` skips and/or should skip `.*`, `_*` directories and filenames, like the `go` tool does.

I'm on recent nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25213
