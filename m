From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Thu, 22 Aug 2019 00:53:16 +0000
Message-ID: <67206.rc316458999@nixpkgs.nixlore.dev>
In-Reply-To: <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316458999
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -1,71 +1,123 @@
> [...]
> +  srcFilename = component: arch: version: rel:
> +    "instantclient-${component}-${arch}-${version}" +
> +    (optionalString (rel != "") "-${rel}") +
> +    (optionalString (arch == "linux.x64") "dbru") + # ¯\_(ツ)_/¯
> +    ".zip";
>  
> +  # fetcher for the clickthrough artifacts (requiring manual download)
> +  fetchClickThrough =  srcFilename: hash: (requireFile {

Failed on `darwin` without including `sha256 = hash;`.
