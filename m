From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: 18.1.0.0.0 -> 19.3.0.0.0 (x86_64-darwin)
Date: Tue, 10 Sep 2019 01:10:42 +0000
Message-ID: <68381.rc322515653@nixpkgs.nixlore.dev>
In-Reply-To: <68381.rc322508694@nixpkgs.nixlore.dev>
References: <68381@nixpkgs.nixlore.dev> <68381.rc322508694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68381#discussion_r322515653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -59,25 +55,15 @@ let
> [...]
> -    url = "https://www.oracle.com/database/technologies/instant-client/downloads.html";
> -    sha256 = hash;
> -  });
> -
>    # fetcher for the non clickthrough artifacts
> -  fetchSimple = srcFilename: hash: fetchurl {
> +  fetcher = srcFilename: hash: fetchurl {
>      url = "https://download.oracle.com/otn_software/linux/instantclient/193000/${srcFilename}";

This would break fetching for linux.

I guess we'd need a second "lookup table" called `shortArch`, and use that in `fetcher` as well. Could you update the PR to do that?
