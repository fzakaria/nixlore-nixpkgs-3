From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixops-dns: init
Date: Fri, 02 Feb 2018 12:25:33 +0000
Message-ID: <34511.rc165631718@nixpkgs.nixlore.dev>
In-Reply-To: <34511.patch.56b6a52c8859@nixpkgs.nixlore.dev>
References: <34511@nixpkgs.nixlore.dev> <34511.patch.56b6a52c8859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34511#discussion_r165631718
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
> @@ -0,0 +1,67 @@
> [...]
> +with lib;
> +let
> +  pkg = pkgs.nixops-dns;
> +  cfg = config.services.nixops-dns;
> +in
> +
> +{
> +  options = {

One more thing that needs to be considered - nixops database location. Current nixops-dns implementation will always look into current user home dir https://github.com/kamilchm/nixops-dns/blob/f6c3f79a09e649033b49e9403d654bdc1308612f/main.go#L20-L28
Do you have an idea how to make it usable in a system service?
