From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 3.0.0-delta -> 4.0.3 (fixes broken package)
Date: Sat, 07 Sep 2019 08:18:51 +0000
Message-ID: <68158.rc321960630@nixpkgs.nixlore.dev>
In-Reply-To: <68158.rc321958367@nixpkgs.nixlore.dev>
References: <68158@nixpkgs.nixlore.dev> <68158.rc321958367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68158#discussion_r321960630
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -1,46 +1,62 @@
> [...]
> +    fetchSubmodules = true;
> +    sha256 = "18bl4k0qgh47d9k5ipfvypfj1il678c0ws64a8adn8k21jajzkik";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper qmake ];
> +  patches = [
> +    ( fetchpatch {
> +      url = "https://github.com/abbradar/Mudlet/commit/4f9450e9f66ac72f502e52951ff04b8ac8d123b3.patch";

They already merged it upstream actually: https://github.com/Mudlet/Mudlet/commit/6306f99a847416dc8a690e57552553136ca77ea6
