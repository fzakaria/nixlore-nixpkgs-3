From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 30 Oct 2019 12:58:12 +0000
Message-ID: <61253.rc340596887@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r340596887
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +      /* py */
> +  /* ]; */
> +  doCheck = false;
> +
> +
> +  /* TODO get rid of 3.7 hardcode */
> +  postInstall = ''
> +  cp $resnet50/* $out/lib/python3.7/site-packages/deeplabcut/pose_estimation_tensorflow/models/pretrained/

```suggestion
  cp $resnet50/* $out/lib/${python.libPrefix}/site-packages/deeplabcut/pose_estimation_tensorflow/models/pretrained/
```

It might make sense to use symlinks here.
