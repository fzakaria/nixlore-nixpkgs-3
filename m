From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: Always add meta.homepage to the derivation
Date: Fri, 29 Sep 2017 15:53:39 +0000
Message-ID: <29815.rc141903549@nixpkgs.nixlore.dev>
In-Reply-To: <29815.rc141895002@nixpkgs.nixlore.dev>
References: <29815@nixpkgs.nixlore.dev> <29815.rc141895002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29815#discussion_r141903549
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -198,32 +198,28 @@ with pkgs;
> [...]
> +                    login ''$${varBase}USERNAME
> +                    password ''$${varBase}PASSWORD
> +            EOF
> +          '';
> +          netrcImpureEnvVars = [ "${varBase}USERNAME" "${varBase}PASSWORD" ];
> +        }))
> +      // passthruAttrs // { inherit name; };
> +  in fetcher fetcherArgs // { meta.homepage = "${baseUrl}/"; inherit rev; };

Good points, thanks! I've changed it accordingly.
