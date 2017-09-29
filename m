From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: Always add meta.homepage to the derivation
Date: Fri, 29 Sep 2017 14:59:28 +0000
Message-ID: <29815.rc141890280@nixpkgs.nixlore.dev>
In-Reply-To: <29815.rc141835370@nixpkgs.nixlore.dev>
References: <29815@nixpkgs.nixlore.dev> <29815.rc141835370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29815#discussion_r141890280
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -223,7 +222,8 @@ with pkgs;
>          EOF
>        '';
>        netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
> -    } // passthruAttrs) // { inherit rev; };
> +    } // passthruAttrs) // { inherit rev; })
> +  // { meta.homepage = "${baseUrl}/"; };

Did some refactoring in 5d0f7dc721997424c85624df0713c07b9cc79fc4 which makes it possible. If I didn't miss anything 5d0f7dc721997424c85624df0713c07b9cc79fc4 shouldn't change the result at all.

The refactoring was necessary to avoid the `passthruAttrs` redundancy as these attributes are required for both `fetchzip` and `fetchgit` (e.g. the `sha256` attribute).
