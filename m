From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 15:29:41 +0000
Message-ID: <45030.rc224996806@nixpkgs.nixlore.dev>
In-Reply-To: <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.patch.21bb1fa004aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r224996806
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -23,35 +23,42 @@
> [...]
>      inherit version useGLVND useProfiles;
>      inherit (stdenv.hostPlatform) system;
> +    inherit i686bundled;
>  
> -    outputs = [ "out" ] ++ optional (!libsOnly) "bin";
> +    outputs = ([ "out" ]
> +        ++ (optional (i686bundled) "lib32"))
> +        ++ optional (!libsOnly) "bin";

Unnecessary parens, same as
```nix
{
  outputs = [ "out" ]
    ++ optional i686bundled "lib32"
    ++ optional (!libsOnly) "bin";
}
