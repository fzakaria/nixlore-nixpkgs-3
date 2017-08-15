From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixpkgs config: NIXPKGS_CONFIG -> <nixpkgs-config>
Date: Tue, 15 Aug 2017 19:53:29 +0000
Message-ID: <28240.rc133286269@nixpkgs.nixlore.dev>
In-Reply-To: <28240.rc133184159@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev> <28240.rc133184159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240#discussion_r133286269
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -24,16 +24,26 @@ in
> [...]
> +          throw (configFile + " must be a file")
> +        else import configFile
> +      else if configFile2 != "" && pathExists configFile2 then
> +        if isDir configFile2 then
> +          throw (configFile2 + " must be a file")
> +        else import configFile2
> +      else if configFile3 != "" && pathExists configFile3 then
> +        if isDir configFile then

Ouch, good spot.
