From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Sun, 15 Dec 2019 18:51:20 +0000
Message-ID: <15399.c565836116@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-565836116
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try in https://github.com/flokli/nixpkgs/commit/60d774c92a481daacf7d3844c7546b6da2d76804.

A
```
go build -ldflags "-v -linkmode external -extldflags -static"
````

of a simple helloworld project now succeeds.

However the `checkPhase` of the go derivation fails (which is why I didn't open a PR yet).
