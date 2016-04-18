From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theano: init at 0.8.1
Date: Mon, 18 Apr 2016 08:56:47 +0000
Message-ID: <14605.c211279199@nixpkgs.nixlore.dev>
In-Reply-To: <14605@nixpkgs.nixlore.dev>
References: <14605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14605#issuecomment-211279199
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO even without GPU support it's useful to get this in, and then to update in a second commit. I was going to have a construct like this:

```
  theano = callPackage ({ withGPU ? false }: buildPythonPackage rec {
    name = "Theano-0.8.1";
    ...
  }) {};
```

So people can pick the with-gpu version like this:

```
(theano.override { withGPU = true; }) 
```

My reasoning is that for libgpuarray to be useful it needs to pull in all of cuda, but theano is also useful without having the full cuda dependency pulled in.
