From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.digital-ocean: 1.13.2 -> 1.15.0
Date: Sat, 29 Feb 2020 01:29:16 +0000
Message-ID: <81217.rc385988076@nixpkgs.nixlore.dev>
In-Reply-To: <81217.rc385541132@nixpkgs.nixlore.dev>
References: <81217@nixpkgs.nixlore.dev> <81217.rc385541132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81217#discussion_r385988076
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/digitalocean/default.nix b/pkgs/development/python-modules/digitalocean/default.nix
> @@ -1,23 +1,51 @@
> [...]
> -  # Package doesn't distribute tests.
> -  doCheck = false;
> +  checkInputs = [
> +    pytest
> +    responses
> +  ] ++ stdenv.lib.optionals (!isPy3k) [
> +    mock
> +  ];

oh ok thanks. i updated it now
