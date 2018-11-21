From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Wed, 21 Nov 2018 06:51:19 +0000
Message-ID: <50679.c440557224@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-440557224
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After examining some other data derivations, I've settled on something like this:

```
  stdenvNoCC.mkDerivation rec {
    name = "resnet50-${version}";
    version = "2018-08-06";
    src = fetchurl {
      url = https://github.com/keras-team/keras-applications/releases/download/resnet/resnet50_weights_tf_dim_ordering_tf_kernels_notop.h5;
      sha256 = "017m98glf5jm9qwsb64mki6s28by2qm3s3pkqidw3z7kmwyv9j36";
    };
    installPhase = ''
      install -D -m 0644 "${src}" "$out/weights.h5"
    '';
    phases = [ "installPhase" ];
  }
```

We only copy files in to the derivation instead of creating symlinks.

By making sure we create a directory, and fixing the name to `weights.h5` it allows downstream users to always know how to refer to the downloaded weights, and it is possible to use it in `checkInputs` or `buildInputs` and it won't complain. However you still need to refer to them directly since there are no setup hooks environment variables to refer to them.

I still find it weird to force that package derivations must create directories. I've also found that some derivations refer to `cacert` package in their buildInputs, but that only makes sense due to the presence of setup hook that automatically sets up a standard environment variable. In the case where it there are no standard environment variables and hence no setup hook, then it doesn't seem that it is useful at all to add such data derivations into `buildInputs` or `checkInputs`.
