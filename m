From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 07:31:05 +0000
Message-ID: <85930.rc415576878@nixpkgs.nixlore.dev>
In-Reply-To: <85930.rc415477794@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.rc415477794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415576878
X-GitHub-Login: thomasjm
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

Yeah that's kind of a mystery, the missing deps didn't seem to be anywhere when I grepped for them. I'm not a .Net expert so no idea why. Resolving this
