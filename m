From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Sun, 10 Nov 2019 21:39:40 +0000
Message-ID: <73158.rc344516654@nixpkgs.nixlore.dev>
In-Reply-To: <73158.rc344493658@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev> <73158.rc344493658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#discussion_r344516654
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -1,31 +1,64 @@
> [...]
> -  doCheck = false;  # too much
> +  geopy37 = {
> +    version = "2.0.0";
> +    disabled = !isPy37;
>  
> -  buildInputs = [ mock tox pylint ];
> +    src = fetchFromGitHub {
> +      owner  = "geopy";

Done
