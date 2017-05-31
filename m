From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:37:22 +0000
Message-ID: <26287.rc119480433@nixpkgs.nixlore.dev>
In-Reply-To: <26287.rc119478699@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.rc119478699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119480433
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-libs.nix b/nixos/modules/config/system-libs.nix
> @@ -0,0 +1,114 @@
> [...]
> +          rm "$i"
> +        fi
> +      done
> +    '';
> +  };
> +
> +  libPath = mkLibPath pkgs;
> +  libPath32 = mkLibPath pkgs.pkgsi686Linux;

@nbp Not the whole system, only libraries which need to be multiarch. We already do this with video drivers, this just extends the idea to similar packages.
