From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 04:47:09 +0000
Message-ID: <51161.rc236939339@nixpkgs.nixlore.dev>
In-Reply-To: <51161.patch.c134182910e1@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev> <51161.patch.c134182910e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#discussion_r236939339
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -10,14 +10,14 @@
> [...]
>    src = fetchFromGitHub {
>      name   = "palemoon-src";
>      owner  = "MoonchildProductions";
> -    repo   = "Pale-Moon";
> -    rev    = version + "_Release";
> -    sha256 = "0ir5gzhw98gfn15x58g1fwi11jd7gysvacqxg1v0jdjhgdl4m5sx";
> +    repo   = "UXP";
> +    rev    = "PM" + version + "_Release";

`"PM${version}_Release"` is nicer than `"" + ""`
