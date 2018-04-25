From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Wed, 25 Apr 2018 09:20:42 +0000
Message-ID: <39255.c384221046@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-384221046
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite sure that this the broken tests are realated to `nixpkgs`. I tried to run the tests in the following docker container and it worked fine:

``` dockerfile
FROM python:3

RUN apt-get update && apt-get install -y cmake libopenblas-dev libpng-dev libjpeg-dev git
RUN pip install pytest

RUN git clone https://github.com/davisking/dlib /build-env
WORKDIR /build-env

RUN python setup.py test
```

However when I clone `dlib` to my machine (currently `18.03.132008.ad771371fb2 (Impala)`) and open a nix shell with the project's dependencies, I can reproduce the segfault.

I'm not yet sure what the cause is, but I suspect that it's some kind of incompatibility between several libraries. However I'll be busy today, I surely hope to do some furhter investigation tonight though :-)
