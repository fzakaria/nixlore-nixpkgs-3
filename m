From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify-server: init at 2.0.10
Date: Sat, 05 Oct 2019 22:35:12 +0000
Message-ID: <70441.c538694671@nixpkgs.nixlore.dev>
In-Reply-To: <70441@nixpkgs.nixlore.dev>
References: <70441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70441#issuecomment-538694671
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to know this fixes #67384 :relaxed: . I'm aware of the version issue. According to [upstream's build instructions](https://gotify.net/docs/build), We need to use the following ldflags:

```
-w -s -X main.Version=$(git describe --tags | cut -c 2-) -X main.BuildDate=$(date "+%F-%T") -X main.Commit=$(git rev-parse --verify HEAD)  -X main.Mode=prod
```

I've set in the current build `main.Version=${version}` and `main.Mode=prod`. Should we add the rest? I'm not sure what `-w -s` mean but the commit hash is not easily retrievable since we use a release tarball and the `BuildDate` should always be 1970 so what difference would that make?

@Ma27 did you try to run upstream's compiled version of gotify and got a different response for the version? I wouldn't mind working on that so we'll emulate better upstream's behavior while maintaining the executable reproducible.
