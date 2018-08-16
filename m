From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Thu, 16 Aug 2018 20:21:21 +0000
Message-ID: <45056.rc210729354@nixpkgs.nixlore.dev>
In-Reply-To: <45056.rc210427403@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev> <45056.rc210427403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#discussion_r210729354
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/20kly/default.nix b/pkgs/games/20kly/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, fetchurl
> +, python }:
> +
> +python.pkgs.buildPythonApplication rec {
> +  pname = "20kly";
> +  version = "1.4";
> +  format = "other";
> +  disabled = !(python.isPy3 or true);

Sorry, that doesn't even exist :sweat_smile:. I meant `python-packages.nix`-specific, which I don't use because this is an application
