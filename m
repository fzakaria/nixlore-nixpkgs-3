From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: fix build on darwin
Date: Wed, 15 Jul 2015 23:54:18 +0000
Message-ID: <8732.c121778332@nixpkgs.nixlore.dev>
In-Reply-To: <8732@nixpkgs.nixlore.dev>
References: <8732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8732#issuecomment-121778332
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The re-ordering of the `buildInputs` will cause a mass-rebuild of anything that depends on `gnupg`. It would be better to do

```
   buildInputs
     = [ readline zlib libgpgerror libgcrypt libassuan libksba pth openldap bzip2 ]
    ++ stdenv.lib.optional (!stdenv.isDarwin) libusb 
    ++ [ curl libiconv ];
```

even though it's ugly..
