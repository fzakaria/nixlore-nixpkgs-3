From: "xxxserxxx" <xxxserxxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update upstream gotop package
Date: Mon, 08 Jun 2020 16:11:36 +0000
Message-ID: <81560.c640726262@nixpkgs.nixlore.dev>
In-Reply-To: <81560@nixpkgs.nixlore.dev>
References: <81560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81560#issuecomment-640726262
X-GitHub-Login: xxxserxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam, I released v4.0.0 of gotop.  It's tagged as such.  I'm not sure how all distributions manage this sort of thing so here are some caveats:

1. The command-line arguments changed in a way that is not backwards compatible.  It's equivalent to an API incompatability.
2. The compilation should change to include building in the version and build date into the executable; I'm no longer manually updating the version string in the source code.  It might look like this:

```
  BUILDDATE=$(date +%Y%m%dT%H%M%S)
  go build \
    -ldflags "-X main.Version=${VERSION} -X main.BuildDate=${BUILDDATE}" \
    -buildmode=pie \
    ./cmd/gotop
```

We build with `pie` on Arch because Arch complains otherwise about relocatable security issues, but whatever is standard for Nix should be used here. `VERSION` should be taken from the package version -- gotop versions are prefixed with a `v` e.g. `v4.0.0`.

Thank you
