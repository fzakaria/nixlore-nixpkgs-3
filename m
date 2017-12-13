From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Go binaries with CGO disabled
Date: Wed, 13 Dec 2017 15:28:42 +0000
Message-ID: <32617.c351425155@nixpkgs.nixlore.dev>
In-Reply-To: <32617@nixpkgs.nixlore.dev>
References: <32617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32617#issuecomment-351425155
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately your preBuild hook didn't change anything and the compilation still fails with the same error. However, I was able to make _some_ progress using:

```
CGO_ENABLED=0;
buildFlags = "-pkgdir=$TMPDIR";
```

This seems to trigger a successful rebuild of the standard library (including `net`), however a lot of our dependencies are now failing. For example:

```
golang.org/x/text/unicode/norm
# golang.org/x/text/unicode/norm
go/src/golang.org/x/text/unicode/norm/normalize.go:15:2: can't find import: "golang.org/x/text/transform"
```
```
golang.org/x/crypto/bcrypt                                                                                         
# golang.org/x/crypto/bcrypt                                                                                       
go/src/golang.org/x/crypto/bcrypt/bcrypt.go:15:2: can't find import: "golang.org/x/crypto/blowfish"
```
