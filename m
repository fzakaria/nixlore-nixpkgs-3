From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Tue, 14 Apr 2020 02:18:02 +0000
Message-ID: <83905.rc407825906@nixpkgs.nixlore.dev>
In-Reply-To: <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev> <83905.patch.5160beb88661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#discussion_r407825906
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ursadb/default.nix b/pkgs/servers/ursadb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "10dax3mswq0x4cfrpi31b7ii7bxl536wz1j11b7f5c0zw9pjxzym";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ursadb $out/bin/
> +    cp ursadb_new $out/bin/
> +    cp ursadb_trim $out/bin/

You could do this on one like, e.g.

```
cp ursadb ursadb_new ursadb_trim $out/bin/
```
