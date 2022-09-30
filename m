From: "mitar" <mitar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Fri, 30 Sep 2022 00:00:51 +0000
Message-ID: <15399.c1262949037@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-1262949037
X-GitHub-Login: mitar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wiki didn't work for me inside `buildGo118Module`. I had to do the following:

```
  nativeBuildInputs = [musl];

  CGO_ENABLED = 0;

  ldflags = [
    "-linkmode external"
    "-extldflags '-static -L${musl}/lib'"
  ];
```

So important part is `CGO_ENABLED` because by default `buildGo118Module` sets `CGO_ENABLED=1`. I also decided to use musl so that I do not get warnings like:

```
warning: Using 'getaddrinfo' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
```

Also setting `LDFLAGS` (nor `CGO_LDFLAGS`) didn't work for me. So I pass `-L` to `-extldflags` instead.
