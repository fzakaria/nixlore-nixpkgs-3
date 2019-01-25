From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Fri, 25 Jan 2019 16:13:05 +0000
Message-ID: <44086.rc251041082@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251041082
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +      repo = "paperless";
> +      rev = version;
> +      sha256 = "160idy0vwzkb134axkiyj3yf85cgwggz0846w99fb7nckhx7v51m";
> +    };
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    phases = [ "unpackPhase" "patchPhase" "buildPhase" "checkPhase" ];

I don't think we want to be doing this anymore https://github.com/NixOS/nixpkgs/issues/28910
