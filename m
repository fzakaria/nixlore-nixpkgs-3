From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 17:50:07 +0000
Message-ID: <76542.rc429379276@nixpkgs.nixlore.dev>
In-Reply-To: <76542.rc429351702@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.rc429351702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429379276
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -161,22 +156,30 @@ in
> [...]
>  
> +    # These entries are required for "hostname -f" and to resolve both the
> +    # hostname and FQDN correctly:
>      networking.hosts = {
> -      "127.0.0.1" = [ "localhost" ];
> -    } // optionalAttrs (cfg.hostName != "") {
> -      "127.0.1.1" = [ cfg.hostName ];
> +      "127.0.0.1" = localhostHostname;

Should I also use `127.0.0.2` then? The reason seems to be the following:
```
src/nss-myhostname/nss-myhostname.c:/* We use 127.0.0.2 as IPv4 address. This has the advantage over
src/nss-myhostname/nss-myhostname.c- * 127.0.0.1 that it can be translated back to the local hostname. For
src/nss-myhostname/nss-myhostname.c- * IPv6 we use ::1 which unfortunately will not translate back to the
src/nss-myhostname/nss-myhostname.c- * hostname but instead something like "localhost" or so. */
```

E.g. for `/etc/hosts` using `127.0.1.1` is more typical and our current default so maybe we should use that instead.
