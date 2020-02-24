From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metastore: init at 1.1.2
Date: Mon, 24 Feb 2020 05:29:49 +0000
Message-ID: <80914.rc383090372@nixpkgs.nixlore.dev>
In-Reply-To: <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
References: <80914@nixpkgs.nixlore.dev> <80914.patch.fca772a55171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80914#discussion_r383090372
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/metastore/default.nix b/pkgs/os-specific/linux/metastore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ libbsd ];
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=/" ];
> +
> +  meta = {
> +    description = "Store and restore metadata from a filesystem";
> +    homepage = "https://software.przemoc.net/#metastore";
> +    license = stdenv.lib.licenses.gpl2;
> +    maintainers = stdenv.lib.maintainers.sstef;

needs to be an array
```suggestion
    maintainers = with maintainers; [ sstef ];
```
