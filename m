From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Tue, 03 Apr 2018 21:30:07 +0000
Message-ID: <32438.c378405683@nixpkgs.nixlore.dev>
In-Reply-To: <32438@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#issuecomment-378405683
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another one: multiprocessig tests fail with 
```
RuntimeError: refcounted file mapping not supported on your system at /tmp/nix-build-python3.6-pytorch-0.3.0.drv-0/source/torch/lib/TH/THAllocator.c:525
```

I think the `optionalString` has to be sth like this:

```
preConfigure = lib.optionalString (cudaSupport && cudnn != null) "export CUDNN_INCLUDE_DIR=${cudnn}/include";
```

@akamaus you still interested in updating this PR? Might be worth updating to 0.3.1 as well.
