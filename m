From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix error handling and return code
Date: Fri, 16 Feb 2018 01:04:25 +0000
Message-ID: <35017.c366114955@nixpkgs.nixlore.dev>
In-Reply-To: <35017@nixpkgs.nixlore.dev>
References: <35017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35017#issuecomment-366114955
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight: I'm unable to reproduce this, `nix-prefetch-git` on `https://golang.org/x/net` results in the following output with exit code 1:

```sh-session
$ nix-prefetch-git https://golang.org/x/net --rev 9831f2c3ac1068a78f50
Initialized empty Git repository in /tmp/git-checkout-tmp-AREolhSA/net-9831f2c/.git/
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?
fatal: https://golang.org/x/net/info/refs not valid: is this a git repository?
Unable to checkout 9831f2c3ac1068a78f50 from https://golang.org/x/net.
$ echo $?
1
$ 
```

You mention `https://golang.org/x/net` at first but in the example you use `https://github.com/ugorji/go`. The latter is actually a Git repository.

Do you have the output without these changes applied, but using `https://golang.org/x/net`?
