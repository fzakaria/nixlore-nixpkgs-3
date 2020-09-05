From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Add plasma-phone package
Date: Sat, 05 Sep 2020 11:32:53 +0000
Message-ID: <58370.rc483942111@nixpkgs.nixlore.dev>
In-Reply-To: <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
References: <58370@nixpkgs.nixlore.dev> <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58370#discussion_r483942111
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-phone/default.nix b/pkgs/desktops/plasma-5/plasma-phone/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  qtwayland, qttools
> +}:
> +
> +let inherit (lib) getBin getLib; in
> +
> +mkDerivation {
> +  name = "plasma-phone";

The upstream project is named `plasma-phone-components`, not `plasma-phone`. We should give our package the same name unless we have a good reason not to.
