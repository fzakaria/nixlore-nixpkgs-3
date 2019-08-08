From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Thu, 08 Aug 2019 16:35:09 +0000
Message-ID: <66311.c519594304@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-519594304
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't use the sandboxed builds (I believe it has something to do with user namespaces being disabled due to an RH Enterprise security policy I can do nothing about):

```
installing 'bazel-0.28.0'
these derivations will be built:
  /nix/store/lklxx2jnrx3ad7h78ic18vda66p17g7w-bazel-0.28.0.drv
error: cloning builder process: Invalid argument
error: unable to start build process
```
As I mentioned no other package from nixpkgs I installed (a lot) has this problem on my system. On the other hand I am not customizing bazel in any way so the binary cache would solve the issue for me. Is there a way to diagnose why it is not available for bazel?
