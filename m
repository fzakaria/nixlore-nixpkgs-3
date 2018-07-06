From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on darwin, curl uses system root certs
Date: Fri, 06 Jul 2018 05:20:20 +0000
Message-ID: <42317.c402928783@nixpkgs.nixlore.dev>
In-Reply-To: <42317@nixpkgs.nixlore.dev>
References: <42317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42317#issuecomment-402928783
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed `go get` for me. Thanks a lot @LnL7!
```
$ # Reproduce the curl issue by running 'go get' on ArneVogel/concat's sources.
$ nix-env -i go
$ git clone https://github.com/ArneVogel/concat.git
$ cd concat/
$ go get
# cd .; git clone https://github.com/abiosoft/semaphore <snip>/go/src/github.com/abiosoft/semaphore
Cloning into '<snip>/go/src/github.com/abiosoft/semaphore'...
fatal: unable to access 'https://github.com/abiosoft/semaphore/': error setting certificate verify locations:
  CAfile: /etc/ssl/cert.pem
  CApath: none
package github.com/abiosoft/semaphore: exit status 128
$ cd ..

$ # Install go with LnL7's patch.
$ git clone https://github.com/LnL7/nixpkgs.git
$ cd nixpkgs/
$ git checkout 288939ce22a8d63077e888db227289d9e36d41e5
$ nix-env -i -f ./default.nix go
$ cd ..

$ # Try 'go get' again. Observe that it succeeds (kinda...).
$ cd concat/
$ go get
go get: no install location for directory <snip>/concat outside GOPATH
	For more details see: 'go help gopath'
```
