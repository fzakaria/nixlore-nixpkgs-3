From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built-in cross compile not working for non-simple cases
Date: Sun, 06 Jan 2019 20:33:52 +0000
Message-ID: <52260.c451772432@nixpkgs.nixlore.dev>
In-Reply-To: <52260@nixpkgs.nixlore.dev>
References: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260#issuecomment-451772432
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more experimentation, this is expected if CGO is enabled during cross-compile build if you don't have the correct C cross-compiler installed:

https://github.com/golang/go/issues/22510

I need to experiment with debian some more to figure out if it's disabling CGO by default
