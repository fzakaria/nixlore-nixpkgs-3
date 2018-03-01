From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Thu, 01 Mar 2018 22:44:01 +0000
Message-ID: <36187.rc171718139@nixpkgs.nixlore.dev>
In-Reply-To: <36187.rc171684636@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.rc171684636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r171718139
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -130,6 +130,18 @@ in
>        '';
>      };
>  
> +    crossSystem = mkOption {
> +      type = types.nullOr types.attrs;

Yes if `system` before is new in 18.03, it should be changed to local system instead. And the description of that config should in that case take into account `crossSystem`: "*for* which NixOS should be built" isn't generally true, should be "*on* which".
