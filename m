From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2: init at 1.4.193
Date: Sun, 15 Jan 2017 08:02:07 +0000
Message-ID: <21893.rc96131977@nixpkgs.nixlore.dev>
In-Reply-To: <21893.patch.3da0f4726331@nixpkgs.nixlore.dev>
References: <21893@nixpkgs.nixlore.dev> <21893.patch.3da0f4726331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21893#discussion_r96131977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      '';
> +    in ''
> +      mkdir -p $out
> +      cp -R * $out
> +
> +      echo '${h2ToolScript}' > $out/bin/h2tool.sh
> +
> +      chmod +x $out/bin/*.sh

can you also replace the java reference in `h2.sh`:

```
substituteInPlace $out/bin/h2.sh --replace "java" "${jre}/bin/java"
```
