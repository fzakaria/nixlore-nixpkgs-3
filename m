From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Tue, 18 Feb 2020 16:53:23 +0000
Message-ID: <73723.rc380802463@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r380802463
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sycl-info/default.nix b/pkgs/development/libraries/sycl-info/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +let
> +  rev = "b47d498ee2d6b77ec21972de5882e8e12efecd6c";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "sycl-info";
> +  version = builtins.substring 0 7 rev;

when not selecting from a release, the paradigm is to do `unstable-YYYY-MM-DD` of the commit
