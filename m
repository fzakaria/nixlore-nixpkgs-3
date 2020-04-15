From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add possibility to fetch release assets
Date: Wed, 15 Apr 2020 11:49:35 +0000
Message-ID: <85289.c613990499@nixpkgs.nixlore.dev>
In-Reply-To: <85289@nixpkgs.nixlore.dev>
References: <85289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85289#issuecomment-613990499
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What benefits does this abstraction provide over using `fetchurl`?

```
src = fetchurl {
  url = "https://github.com/hannesm/duration/releases/download/${version}/duration-${version}.tbz";
  sha256 = "0m9r0ayhpl98g9vdxrbjdcllns274jilic5v8xj1x7dphw21p95h";
};
```

We don't need things like `fetchzip` for releases assets since they are not suppose to change.
