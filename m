From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Fri, 26 Aug 2022 07:04:41 +0000
Message-ID: <35387.c1228131677@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-1228131677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tensorflow CUDA config scripts [currently use `ldconfig -p`](https://github.com/tensorflow/tensorflow/blob/f4dac8ea5e9262912ac809f719ef58b5e312b98f/third_party/gpus/find_cuda_config.py#L135) and break [tensorflow-sys](https://github.com/tensorflow/rust/tree/v0.19.0/tensorflow-sys) builds in NixOS.

This line probably needs to be changed in NixOS, to look from a hard coded path.

https://github.com/tensorflow/tensorflow/blob/f4dac8ea5e9262912ac809f719ef58b5e312b98f/third_party/gpus/find_cuda_config.py#L166
