From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Mon, 23 Sep 2019 18:47:39 +0000
Message-ID: <69219.rc327272594@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc327082209@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc327082209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r327272594
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,61 @@
> [...]
> -  name = "${pname}-${version}";
> +
>    src = fetchFromGitHub {
>      owner = "be5invis";
> -    repo ="Iosevka";
> -    rev = "v${version}";
> +    repo = "Iosevka";
> +    rev = version;

That's weird, I built the derivation with just `version` but you're right that it shouldn't exist. I wonder if caching made something odd happen with my build?
