From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Wed, 06 Nov 2019 19:03:58 +0000
Message-ID: <71389.rc343272592@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.7c081dde0686@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.7c081dde0686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r343272592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-tokens/default.nix b/pkgs/development/python-modules/stups-tokens/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  meta = with lib; {
> +    description = "A Python library that keeps OAuth 2.0 service access tokens in memory for your usage.";
> +    homepage = "https://github.com/zalando-stups/python-tokens";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.mschuwalow ];
> +  };

please move meta to the end of the expression, more consistent with other packages
