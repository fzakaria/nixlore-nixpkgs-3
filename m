From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 04 Jan 2020 01:42:28 +0000
Message-ID: <64703.rc363008371@nixpkgs.nixlore.dev>
In-Reply-To: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r363008371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/chronograf/default.nix b/pkgs/servers/monitoring/chronograf/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    go generate -x ./protoboards
> +    go generate -x ./dist
> +  '';
> +
> +  buildFlagsArray = [ ''-ldflags=
> +    -s
> +    -X main.version=${version}
> +  '' ];

Use proper list for compatibility with #72074 

```suggestion
  buildFlags = [
    "-ldflags="
    "-s"
    "-X" "main.version=${version}"
  ];
```
