From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Thu, 06 Jun 2019 07:36:52 +0000
Message-ID: <62739.rc291054092@nixpkgs.nixlore.dev>
In-Reply-To: <62739.patch.232638475d97@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.patch.232638475d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291054092
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # adrdox does not have releases or version numbers. We use dates instead,
> +  # and map them to commit hashes.
> +  commit = {
> +    "20190508" = "e253735b1626ddb49d53f3beee9ca1d4b8ac7dda";
> +  }.${version};
> +
> +  src = fetchTarball {
> +    url = "https://github.com/adamdruppe/adrdox/archive/${commit}.tar.gz";

can this be done with fetchFromGitHub when you are using commits
