From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Fri, 16 Jun 2017 18:46:24 +0000
Message-ID: <26580.rc122508574@nixpkgs.nixlore.dev>
In-Reply-To: <26580.rc122253987@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev> <26580.rc122253987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#discussion_r122508574
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/compiler.patch b/pkgs/development/python-modules/Theano/compiler.patch
> @@ -0,0 +1,16 @@
> [...]
> + 
> +-param = "g++"
> ++param = "@g++@"
> + 
> + # Test whether or not g++ is present: disable C code if it is not.
> + try:
> +-    rc = call_subprocess_Popen(['g++', '-v'])
> ++    rc = call_subprocess_Popen(['@g++@', '-v'])

[Here](https://github.com/Theano/Theano/blob/0.8.X/theano/configdefaults.py#L383) is a link to the relevant bit in the patched file.  As you can see, they treat the Mac case specially by trying to run `clang++`.

Perhaps the patch should delete this compiler determination mess and replace it with

```python
param = "@compiler@"
```

to be substituted at build time by according to the Nix expression.
