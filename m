From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdirstat: init at 1.4
Date: Sat, 29 Jul 2017 10:50:07 +0000
Message-ID: <27720.rc130218521@nixpkgs.nixlore.dev>
In-Reply-To: <27720.patch.b870e8485050@nixpkgs.nixlore.dev>
References: <27720@nixpkgs.nixlore.dev> <27720.patch.b870e8485050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27720#discussion_r130218521
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    substituteInPlace src/StdCleanup.cpp \
> +      --replace /bin/bash ${bash}/bin/bash
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Graphical disk usage analyzer";
> +    homepage = src.meta.homepage;
> +    license = licenses.gplv2;

drop the `v`:

```
license = licenses.gpl2;
```
