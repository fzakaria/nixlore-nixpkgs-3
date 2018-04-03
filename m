From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Tue, 03 Apr 2018 21:12:43 +0000
Message-ID: <32438.c378401138@nixpkgs.nixlore.dev>
In-Reply-To: <32438@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#issuecomment-378401138
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue: The non-cuda build seems to require cuda. I think it's down to this line:

```
preConfigure = lib.optionalString (cudnn != null) "export CUDNN_INCLUDE_DIR=${cudnn}/include";
```
