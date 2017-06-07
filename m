From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Wed, 07 Jun 2017 12:08:13 +0000
Message-ID: <23985.rc120607134@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc120521750@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc120521750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r120607134
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/default.nix b/pkgs/applications/altcoins/zcash/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  name = "zcash" + (toString (optional (!withGui) "d")) + "-" + version;
> +  version = "1.0.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "zcash";
> +    repo  = "zcash";
> +    rev = "d9bfce7539fe5d25c75dae4a0dfebce2e519105f";
> +    sha256 = "1axv15ssw8rzifddwjh2axgb37f1cmdxhs0wprv6q5v51hc8xrzw";

Confirmed; imma bump the version to 1.0.8 to double as to fix with the hash inconsistency.
