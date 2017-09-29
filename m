From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: Always add meta.homepage to the derivation
Date: Fri, 29 Sep 2017 10:16:55 +0000
Message-ID: <29815.rc141835370@nixpkgs.nixlore.dev>
In-Reply-To: <29815.patch.fe02d8c7b62e@nixpkgs.nixlore.dev>
References: <29815@nixpkgs.nixlore.dev> <29815.patch.fe02d8c7b62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29815#discussion_r141835370
X-GitHub-Login: orivej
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

Could you also extract `passthruAttrs` down here?

Then I'd merge this.
