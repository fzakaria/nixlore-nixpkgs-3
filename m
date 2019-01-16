From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.5.0 -> 0.9.0
Date: Wed, 16 Jan 2019 21:42:50 +0000
Message-ID: <51723.c454954284@nixpkgs.nixlore.dev>
In-Reply-To: <51723@nixpkgs.nixlore.dev>
References: <51723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51723#issuecomment-454954284
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the binaries include the output path in them, and `strip -S` doesn't strip it, so it's not a debug symbol. There some information in https://blog.filippo.io/reproducing-go-binaries-byte-by-byte/ about reproducible go binaries, it might be related to the build id.

```
$ go run gosym.go fetch_repo
/tmp/nix-build-bazel-watcher-0.9.0-deps.drv-0/output/external/bazel_gazelle_go_repository_tools/src/github.com/bazelbuild/bazel-gazelle/cmd/fetch_repo/fetch_repo.go
$ go run gosym.go ~/Downloads/nix/store/jcnzfn13w02jn3lbf08pzq68jjz5grv7-bazel-watcher-0.9.0-deps/bazel_gazelle_go_repository_tools/bin/fetch_repo
/build/output/external/bazel_gazelle_go_repository_tools/src/github.com/bazelbuild/bazel-gazelle/cmd/fetch_repo/fetch_repo.go
```
