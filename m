From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Fri, 12 Jun 2020 01:10:26 +0000
Message-ID: <68900.c643009837@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#issuecomment-643009837
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon If you've got a patch ready, go for it! I'm also happy to finish up if you'd prefer that.

However, I noticed [this](https://gist.github.com/betaboon/b0f7d8311297fe6ae6e751783c876272#file-docker-nix-patch-L113) added line in your gist:
```
find $out/libexec -type f -exec remove-references-to -t ${buildPackages.go} '{}' +
```

This line faces the same issue that I tried to address in this PR. If `buildGoPackages` is overridden (to, for example, override the Go version), `buildPackages.go` no longer refers to the intended derivation.

This isn't a big deal in itself, but while cross-compilation Nixpkgs I found a number of similar instances. In this case, this problem doesn't get in the way of the derivation's functionality, it just may result in a bloated closure. https://github.com/NixOS/nixpkgs/pull/68900#discussion_r436745733 suggests a good immediate solution for cases where this sort of issue is more of a problem.
