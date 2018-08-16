From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Thu, 16 Aug 2018 20:47:43 +0000
Message-ID: <45056.rc210736629@nixpkgs.nixlore.dev>
In-Reply-To: <45056.rc210427403@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev> <45056.rc210427403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#discussion_r210736629
X-GitHub-Login: timokau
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

Well there is `python.pkgs.callPackage` (which is used in `python-packages.nix`). But outside of `python-packages` you'd have to choose which `python` to use. Which makes the point about `disabled` kind of moot.

TLDR: I'm probably just not qualified to review a python application, sorry for the noise. I hope @domenkozar will add his opinion.
