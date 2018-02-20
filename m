From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Tue, 20 Feb 2018 21:51:30 +0000
Message-ID: <31507.rc169471788@nixpkgs.nixlore.dev>
In-Reply-To: <31507.rc169469676@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev> <31507.rc169469676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#discussion_r169471788
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -87,101 +95,63 @@ let
> [...]
>  
> +  propagatedBuildInputs = [ numpy six protobuf absl-py ]
> +                 ++ lib.optional (!isPy3k) mock
> +                 ++ lib.optionals (pythonOlder "3.4") [ backports_weakref enum34 ]
> +                 ++ lib.optional withTensorboard tensorflow-tensorboard;
> +
> +  # For some reason, CUDA is not retained in RPATH.
>    doInstallCheck = true;

Fixed.

I'm building Python 2 version now just in case, shiny new Ryzen helps but it still takes a while -- I'll update when it's done.
