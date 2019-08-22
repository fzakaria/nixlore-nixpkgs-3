From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Thu, 22 Aug 2019 11:20:11 +0000
Message-ID: <67206.rc316624716@nixpkgs.nixlore.dev>
In-Reply-To: <67206.rc316458892@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.rc316458892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316624716
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -1,71 +1,123 @@
> [...]
> +  };
> +
> +  # pick the appropriate fetcher depending on the platform
> +  fetcher = if stdenv.hostPlatform.system == "x86_64-linux" then fetchSimple else fetchClickThrough;
> +
> +  # assemble srcs
> +  srcs = map (component:
> +    (fetcher (srcFilename component arch version "") hashes."${component}" or ""))

fixed, thanks.
