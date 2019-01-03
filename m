From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built-in cross compile not working for non-simple cases
Date: Thu, 03 Jan 2019 00:37:49 +0000
Message-ID: <52260.c451028508@nixpkgs.nixlore.dev>
In-Reply-To: <52260@nixpkgs.nixlore.dev>
References: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260#issuecomment-451028508
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some hints here: https://dave.cheney.net/2015/03/03/cross-compilation-just-got-a-whole-lot-better-in-go-1-5

> In the second example, the go tool detects that all the dependencies of this program need to be built
> for the target platform before hello.go can be compiled and builds them, all the way back to the runtime
> package.

Using `env GOOS=darwin GOARCH=amd64 go build -v` on Debian, I can see it building much of the stdlib, including `os/user`.  That was running from https://dl.google.com/go/go1.11.4.linux-amd64.tar.gz - so the prebuilt binaries don't include stdlib objects for other platforms.
