From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgpuarray-cuda: init at -9998.0
Date: Tue, 14 Jun 2016 18:24:41 +0000
Message-ID: <15997.c225971695@nixpkgs.nixlore.dev>
In-Reply-To: <15997@nixpkgs.nixlore.dev>
References: <15997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15997#issuecomment-225971695
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked the `Theano` tests with `numpy_1_11` and they pass successfully, so `numpy_1_10` is needed only for the `libgpuarray` tests. It is definitely better not to get attached to a particular version of `python` since `libgpuarray` builds fine both with `pythonPackages` and `python3Packages`. 

The presence of `python34Packages` in the initial commit is because of a problem that arises later. To run `Theano` on a GPU, one needs a package `pycuda`, which depends on `pytools`. The latter two packages can be found in #16236. If you try to install `Theano` with `pythonPackages`, then you run into a problem

```
error: nose-parameterized-0.5.0 not supported for interpreter python2.7
```

but if you try to install it with `python3Packages`, then you get

```
TypeError: decorator() missing 1 required positional argument: 'caller'
```

while building `pytools`. The problem has been induced by `python-3.5`, but `python-3.4` works fine.
