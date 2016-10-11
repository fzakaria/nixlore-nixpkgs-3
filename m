From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Tue, 11 Oct 2016 08:01:01 +0000
Message-ID: <19180.rc82741111@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.1657d28895c4@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.1657d28895c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r82741111
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hiera-eyaml/default.nix b/pkgs/tools/system/hiera-eyaml/default.nix
> @@ -1,22 +1,9 @@
> [...]
> -
> -  buildCommand = ''
> -    mkdir -p $out/bin
> -    ln -s ${env}/bin/eyaml $out/bin/eyaml
> -  '';
> +bundlerEnv {
> +  inherit ruby;
> +  pName = "hiera-eyaml";

Here also.
