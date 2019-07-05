From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: init at 0.5
Date: Fri, 05 Jul 2019 07:38:37 +0000
Message-ID: <64320.rc300571567@nixpkgs.nixlore.dev>
In-Reply-To: <64320.rc300520411@nixpkgs.nixlore.dev>
References: <64320@nixpkgs.nixlore.dev> <64320.rc300520411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64320#discussion_r300571567
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "lazydocker-${version}";

> ```suggestion
>   pname = "lazydocker";
> ```

:+1: 

> And renove `rec`

If I remove `rec` from the argument to `buildGoModule`, I won't anymore be able to use
```nix
"v${version}"
```
for `rev` below.

Please advise.
