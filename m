From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.alerta-server: refactor fix broken build
Date: Fri, 11 Sep 2020 09:25:53 +0000
Message-ID: <76789.rc486904807@nixpkgs.nixlore.dev>
In-Reply-To: <76789.patch.01d370db895d@nixpkgs.nixlore.dev>
References: <76789@nixpkgs.nixlore.dev> <76789.patch.01d370db895d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76789#discussion_r486904807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "jamesls";
> +    repo = "fakeredis";
> +    rev = version;
> +    sha256 = "0j2y7mxdp63ida5f5l9hc75sjz1rqdz2dm4zairg0aksqrz197qa";
> +  };
> +
> +  propagatedBuildInputs = [
> +    redis

Perhaps this should go to `buildInputs`?
