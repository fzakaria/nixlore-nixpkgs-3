From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Fri, 27 Apr 2018 19:51:25 +0000
Message-ID: <39515.rc184790379@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#discussion_r184790379
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -126,7 +127,8 @@ let
>      trivialBuilders
>      splice
>      allPackages
> -    aliases
> +    (if (config.quickEval or false) then (self: super: {}) else defaultOverrides)

@nbp Does this flag make sense to you? My main goal is to get rid of overrides and aliases in Nixpkgs. Making their overlays optional seems like a straightforward way to do that (of course it will break eval currently, but give us a way to find where their used).
