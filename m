From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Rework goPackages
Date: Mon, 13 Jun 2016 17:51:11 +0000
Message-ID: <16017.c225657125@nixpkgs.nixlore.dev>
In-Reply-To: <16017@nixpkgs.nixlore.dev>
References: <16017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16017#issuecomment-225657125
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libs.json` was simple succession from one big `go-packages.nix`.
JSON was influenced by https://github.com/NixOS/nixpkgs/pull/13819. We can change it to Nix but that could get us back to `go-packages.nix` and if we want to reuse dependencies in one big file where people do many manual changes this can't be easily automated with Go which is the best for automation in Go ecosystem. Could you provide an example of refactoring one simple Go package done with only Nix that could drive us to better direction?
Do you have an example when you can't share a library now? For a C dependency you need to add it at `buildGoPackage` level like https://github.com/kamilchm/nixpkgs/blob/a5a1d45636e87e8872d94d6e86e43af44eb8c3ba/pkgs/tools/X11/go-sct/default.nix#L18
It may not be the best but it doesn't look like a big duplication with current set of packages. Nevertheless, as I said I'm open for ideas. 
Saying about structure and metadata I mean that it should encourage people to provide better looking packages when you're doing `pks/servers/monitoring/something/default.nix` and it will be your own package to maintain than throwing few new lines surrounded with almost no metadata in `go-packages.nix`.
