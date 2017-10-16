From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc2-headless: init at 3.17
Date: Mon, 16 Oct 2017 20:01:26 +0000
Message-ID: <30481.rc144952460@nixpkgs.nixlore.dev>
In-Reply-To: <30481.patch.188a413ebc0d@nixpkgs.nixlore.dev>
References: <30481@nixpkgs.nixlore.dev> <30481.patch.188a413ebc0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30481#discussion_r144952460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/sc2-headless/default.nix b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out
> +    cp -r * $out
> +    rm -r $out/Libs
> +  '';
> +
> +  preFixup = ''
> +    find $out -type f -print0 | while IFS=''' read -d ''' -r file; do
> +      isELF "$file" || continue

Looks great!
