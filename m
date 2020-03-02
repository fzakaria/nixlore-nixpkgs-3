From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.4 -> 0.5.1
Date: Mon, 02 Mar 2020 23:34:13 +0000
Message-ID: <81559.rc386715518@nixpkgs.nixlore.dev>
In-Reply-To: <81559.patch.b1237f5569b7@nixpkgs.nixlore.dev>
References: <81559@nixpkgs.nixlore.dev> <81559.patch.b1237f5569b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81559#discussion_r386715518
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -9,13 +9,16 @@
> [...]
>  
>    disabled = pythonOlder "3.6";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "1canj9w72wh1rcw6fivrvaahpxy13gb6gh1k8nss6bgixalvnq9m";
> +  # pypi tarball miss tests
> +  src = fetchFromGitHub {

out of curiosity, is there a reason to use github over pypi?
