From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Fri, 31 Mar 2017 11:55:10 +0000
Message-ID: <24476.rc109144145@nixpkgs.nixlore.dev>
In-Reply-To: <24476.rc109116750@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.rc109116750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r109144145
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
> @@ -1,42 +1,72 @@
> [...]
> +            '"connection":"$connection",'
> +            '"remote_addr":"$remote_addr",'
> +            '"host":"$host",'
> +            '"timestamp":"$time_iso8601",'
> +            '"request":"$request",'
> +            '"http_referer":"$http_referer",'
> +            '"upstream_addr":"$upstream_addr"}';
> +          '';

The test came originally from https://github.com/NixOS/nixpkgs/pull/23279. I agree that we could probably simplify it a bit.
