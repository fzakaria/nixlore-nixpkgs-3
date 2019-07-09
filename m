From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Tue, 09 Jul 2019 01:24:45 +0000
Message-ID: <64453.rc301362672@nixpkgs.nixlore.dev>
In-Reply-To: <64453.rc301236458@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.rc301236458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301362672
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/Martchus/cpp-utilities;
> +    description = "Common C++ classes and routines used by my applications such as argument parser, IO and conversion utilities";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ doronbehar ];
> +  };

I think `platforms` should be present to allow [hydra have prebuilts](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes)
>Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.
