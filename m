From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 30 Oct 2019 15:36:25 +0000
Message-ID: <61253.rc340692897@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc340590274@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc340590274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r340692897
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +assert cudaSupport -> cudatoolkit != null
> +                   && cudnn != null
> +                   && nvidia_x11 != null;
> +
> +let
> +  my_tf = tensorflow.override {
> +      cudaSupport = true; nvidia_x11 = nvidia_x11;
> +      cudatoolkit = cudatoolkit; cudnn = cudnn;

also note that there's now a tensorflowWithCuda package now... unfortunately it's broken due to the bazel bump
