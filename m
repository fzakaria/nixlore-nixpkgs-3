From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] havoc: init at 2019-12-08
Date: Thu, 30 Apr 2020 05:45:03 +0000
Message-ID: <86375.rc417766067@nixpkgs.nixlore.dev>
In-Reply-To: <86375.patch.8aee17466bf0@nixpkgs.nixlore.dev>
References: <86375@nixpkgs.nixlore.dev> <86375.patch.8aee17466bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86375#discussion_r417766067
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/havoc/default.nix b/pkgs/applications/misc/havoc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -D -m 644 havoc.cfg -t $out/etc/${pname}/
> +    install -D -m 644 README.md -t $out/share/doc/${pname}-${version}/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A minimal terminal emulator for Wayland";
> +    homepage = "https://github.com/ii8/havoc";
> +    licenses = with licenses; [ mit publicDomain ];

```suggestion
    license = with licenses; [ mit publicDomain ];
```
