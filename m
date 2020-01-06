From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Mon, 06 Jan 2020 10:30:52 +0000
Message-ID: <76825.rc363238414@nixpkgs.nixlore.dev>
In-Reply-To: <76825.patch.0fe232bb7e8b@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev> <76825.patch.0fe232bb7e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#discussion_r363238414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  modSha256 = "0cfjsiiiff0k1v5j837s4jbp02snqrmv08grm69b3wjhr4145886";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/mdlayher/corerad";
> +    description = "CoreRAD extensible and observable IPv6 NDP RA daemon";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mdlayher ];

```suggestion
    maintainers = with maintainers; [ mdlayher ];
    platforms = platforms.linux;
```
to avoid:
```
internal/corerad/metrics.go:151:16: undefined: getIPv6Autoconf
builder for '/nix/store/nxwf3jpcrm5a295k7886xnmccvkq4kys-corerad-0.1.2.drv' failed with exit code 1
error: build of '/nix/store/nxwf3jpcrm5a295k7886xnmccvkq4kys-corerad-0.1.2.drv' failed
```
