From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint: go: cannot find GOROOT directory: /nix/store/eeeee(...)e-go-1.11/share/go
Date: Thu, 22 Nov 2018 20:09:25 +0000
Message-ID: <50907.c441113433@nixpkgs.nixlore.dev>
In-Reply-To: <50907@nixpkgs.nixlore.dev>
References: <50907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50907#issuecomment-441113433
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's using the builtin go/build package to import packages for linting:

https://github.com/golang/lint/blob/c67002cb31c3a748b7688c27f20d8358b4193582/golint/golint.go#L128

The build package has a Context type that includes a `GOROOT` field: https://golang.org/pkg/go/build/#Context

The function they are calling uses the DefaultContext, which sets its root with: `c.GOROOT = pathpkg.Clean(runtime.GOROOT())`

I will try rebuilding with allowGoReference=false and see if it resolves the issue, and submit a PR if so.

@symphorien - should I make that PR based off of master?  I already have #50908 to bump the version, so it would be easier to add it there, but not an isolated change.
