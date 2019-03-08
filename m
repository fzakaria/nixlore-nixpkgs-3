From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Fri, 08 Mar 2019 19:51:55 +0000
Message-ID: <57080.c471054825@nixpkgs.nixlore.dev>
In-Reply-To: <57080@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#issuecomment-471054825
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `pet` to build this way, but there are still problems to solve:

- [x] Go relies on `$GOPATH` to figure out where to store the cache, otherwise, it defaults to `$HOME/go`. ~~It would be nice to have Go write to a different path instead~~. This seems to work OK!
- [x] If `$GOPATH/go/pkg/mod/cache` does not exist, Go will attempt to reach to network even though all the dependencies are available under `$GOPATH/go/pkg/mod`. Leaving the `$GOPATH/go/pkg/mod/cache` will not work, at it contains VCS repositories that will change anytime upstream changes.
- [x] I ended up removing `$GOPATH/go/pkg/mod/cache/vcs` and leaving `$GOPATH/go/pkg/mod/cache/download`. Does the download directory change? I will have to test that.
