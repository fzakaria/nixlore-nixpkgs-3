From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: theano-with-cuda: patchPhase insertion of from builtins import bytes is throwing an exception
Date: Thu, 25 May 2017 22:03:21 +0000
Message-ID: <26103.c304136995@nixpkgs.nixlore.dev>
In-Reply-To: <26103@nixpkgs.nixlore.dev>
References: <26103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26103#issuecomment-304136995
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From googling around a bit, it seems the problem is you need to have a dependency on the `future` package in order to import `builtins` in Python 2.7.

I've verified that if I add this to the list of installed packages, then the import succeeds okay

```bash
nix-env -iE 'pkgs: (pkgs.nixpkgs {}).python27.withPackages (ppkgs: [ppkgs.TheanoWithCuda ppkgs.future])'
THEANO_FLAGS='device=gpu,floatX=float32' python
```
```
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import theano.sandbox.gpuarray.dnn
Using gpu device 0: Tesla M2070 (CNMeM is disabled, cuDNN not available)
>>> 
```
