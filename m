From: "vladmaraev" <vladmaraev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 20:04:43 +0000
Message-ID: <65041.c538541739@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538541739
X-GitHub-Login: vladmaraev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stites my line 222 looks exactly like you mentioned. I only can build it when I change it to the following: `platforms   = lib.platforms.linux;`
Then output is:
```
1.2.0
Linux-5.0.17-200.fc29.x86_64-x86_64-with-fedora-29-Twenty_Nine
```

But I can't build it with CUDA support: (`ps.pytorchWithCuda`):
```
make: *** [Makefile:5073: magma] Error 2
builder for '/nix/store/jnwxbh823cb7wd0wv9bgivs7l1f9s3nr-magma-2.5.0.drv' failed with exit code 2
cannot build derivation '/nix/store/0hsymlzk898j3gk6r2h00jrr4w1gqlin-python3.7-pytorch-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j42qvpk5hjbamwnxavvapjhsggmdrsyh-python3-3.7.4-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j42qvpk5hjbamwnxavvapjhsggmdrsyh-python3-3.7.4-env.drv' failed
```
