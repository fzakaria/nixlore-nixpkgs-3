From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] habitat: 0.32.2 -> 0.82.0
Date: Fri, 14 Jun 2019 01:02:23 +0000
Message-ID: <63105.rc293629024@nixpkgs.nixlore.dev>
In-Reply-To: <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev> <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105#discussion_r293629024
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -33,8 +31,7 @@ buildRustPackage rec {
>      description = "An application automation framework";
>      homepage = https://www.habitat.sh;
>      license = licenses.asl20;
> -    maintainers = [ maintainers.rushmorem ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> -    broken = true; # mark temporary as broken due git dependencies
> +    maintainers = [ maintainers.boj maintainers.rushmorem ];
> +    platforms = [ "x86_64-linux" ];

Why removing darwin support?
I just successfully build the updated package on MacOS with a minor change.

```suggestion
    platforms = [ "x86_64-linux" "x86_64-darwin" ];
```
