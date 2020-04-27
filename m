From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 06:37:59 +0000
Message-ID: <85930.rc415548491@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415477794@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415477794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415548491
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/create_deps.sh b/pkgs/development/dotnet-modules/python-language-server/create_deps.sh
> @@ -0,0 +1,29 @@
> [...]
> +done
> +# Add extra manually added packages
> +cat ./manual_deps.txt >> all_versions.txt
> +cat all_versions.txt | sed '/^$/d' | sort | uniq > tmp
> +mv tmp all_versions.txt
> +
> +# Retrieve sha256 hashes for each dependency and format fetchNuGet calls into deps.nix
> +./format-deps.sh all_versions.txt > deps.nix

Fair enough, makes sense to me. Although a better solution would be to find out why the scraper doesn't seem to pull in everything, but eh.
