From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: 1.3.0 -> 1.5.1
Date: Tue, 06 Aug 2019 02:42:09 +0000
Message-ID: <66086.rc310862121@nixpkgs.nixlore.dev>
In-Reply-To: <66086.rc310809369@nixpkgs.nixlore.dev>
References: <66086@nixpkgs.nixlore.dev> <66086.rc310809369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66086#discussion_r310862121
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,17 +1,19 @@
> [...]
>    name = "stlink-${version}";
>  
> -  src = fetchurl {
> -    url = "https://github.com/texane/stlink/archive/${version}.tar.gz";
> -    sha256 = "3e8cba21744d2c38a0557f6835a05189e1b98202931bb0183d22efc462c893dd";
> +  src = fetchFromGitHub {
> +    owner = "texane";
> +    repo = "stlink";

I think that's overboard. Github and nixpkgs are different namespaces, there is no need to bind them other than explicitly.
