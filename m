From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: fix for bazel settings for intel mkl, dnnl
Date: Mon, 30 Mar 2020 14:56:32 +0000
Message-ID: <69454.rc400258472@nixpkgs.nixlore.dev>
In-Reply-To: <69454.rc400244286@nixpkgs.nixlore.dev>
References: <69454@nixpkgs.nixlore.dev> <69454.rc400244286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69454#discussion_r400258472
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -144,6 +147,7 @@ let
>  
>      buildInputs = [
>        jemalloc
> +      (if mklSupport then mkl else openblas)

Pushed a change that addresses this as well as the assert and arguments above.  Retesting this now.
