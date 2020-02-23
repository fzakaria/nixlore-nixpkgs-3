From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patroni: init at 1.6.4
Date: Sun, 23 Feb 2020 19:20:14 +0000
Message-ID: <80696.rc383030891@nixpkgs.nixlore.dev>
In-Reply-To: <80696.patch.e6c42d374007@nixpkgs.nixlore.dev>
References: <80696@nixpkgs.nixlore.dev> <80696.patch.e6c42d374007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80696#discussion_r383030891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/patroni/default.nix b/pkgs/servers/sql/patroni/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    urllib3
> +    ydiff
> +  ];
> +
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  meta = with lib; {
> +    homepage = https://patroni.readthedocs.io/en/latest/;

```suggestion
    homepage = "https://patroni.readthedocs.io/en/latest/";
```
