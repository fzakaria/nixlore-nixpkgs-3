From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2nix: 20160307 -> 0.1.0
Date: Fri, 10 Jun 2016 13:44:11 +0000
Message-ID: <16103.c225185491@nixpkgs.nixlore.dev>
In-Reply-To: <16103@nixpkgs.nixlore.dev>
References: <16103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16103#issuecomment-225185491
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another though I have is to create 2 separate forms:
1. `buildGoApp`/`buildGoPackage`/`buildGoProgram`/..... that will be used to build apps exposed in `all-packages` and those will expose only binaries
2. `buildGoEnv` (or sth) than we can use for Go development enviroments used as `nix-shell` where we can specify `goPackages`/`goDeps` to be available in `GOPATH` or can be used as part of `buildGoApp`

What do you think about moving this discussion to the mailing list?
