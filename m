From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feat termdown at 1.11.0
Date: Thu, 02 Mar 2017 21:49:47 +0000
Message-ID: <23403.rc104038544@nixpkgs.nixlore.dev>
In-Reply-To: <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
References: <23403@nixpkgs.nixlore.dev> <23403.patch.7a46f15bc9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23403#discussion_r104038544
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      sha256 = "1i6fxymg52q95n0cbm4imdxh6yvpj3q57yf7w9z5d9pr35cf1iq5";
> +      repo   = "termdown";
> +      owner  = "trehn";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil click pyfiglet ];
> +
> +  meta = {

You can do meta = with stdenv.lib; {

That way you don't have to write stdenv.lib in licenses and platforms
