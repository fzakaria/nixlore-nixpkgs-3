From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.8.0 -> 0.9.0
Date: Mon, 15 Jul 2019 06:48:49 +0000
Message-ID: <64773.rc303301950@nixpkgs.nixlore.dev>
In-Reply-To: <64773.patch.16c9d30a531e@nixpkgs.nixlore.dev>
References: <64773@nixpkgs.nixlore.dev> <64773.patch.16c9d30a531e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64773#discussion_r303301950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
> @@ -52,6 +52,6 @@ buildRustPackage rec {
>      '';
>      homepage = https://the.exa.website;
>      license = licenses.mit;
> -    maintainers = [ maintainers.ehegnes ];
> +    maintainers = [ maintainers.ehegnes maintainers.lilyball ];

nitpick: 
```suggestion
    maintainers = with maintainers; [ ehegnes lilyball ];
```
I don't feel strongly about it, just a little easier for me to parse :)
