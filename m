From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgproxy: init at 2.8.1
Date: Sun, 12 Jan 2020 18:04:35 +0000
Message-ID: <77469.rc365600399@nixpkgs.nixlore.dev>
In-Reply-To: <77469.patch.d13bf9a14fba@nixpkgs.nixlore.dev>
References: <77469@nixpkgs.nixlore.dev> <77469.patch.d13bf9a14fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77469#discussion_r365600399
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/imgproxy/default.nix b/pkgs/servers/imgproxy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  preBuild = ''
> +    export CGO_LDFLAGS_ALLOW='-(s|w)'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast and secure on-the-fly image processing server written in Go";
> +    homepage = https://imgproxy.net;

```suggestion
    homepage = "https://imgproxy.net";
```
