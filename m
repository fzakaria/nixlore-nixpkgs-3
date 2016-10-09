From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: Allow linux i686 builds too
Date: Sun, 09 Oct 2016 19:09:33 +0000
Message-ID: <19400.rc82529128@nixpkgs.nixlore.dev>
In-Reply-To: <19400.patch.d42fb35713e6@nixpkgs.nixlore.dev>
References: <19400@nixpkgs.nixlore.dev> <19400.patch.d42fb35713e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19400#discussion_r82529128
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -10,7 +10,7 @@ let
>      description = "Build tool that builds code quickly and reliably";
>      license = licenses.asl20;
>      maintainers = [ maintainers.philandstuff ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "linux" ];

use 

```
platforms = platforms.linux;
```

instead
