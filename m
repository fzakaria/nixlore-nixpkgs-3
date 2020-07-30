From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timezonemap: init at 0.4.5
Date: Thu, 30 Jul 2020 18:24:45 +0000
Message-ID: <84545.rc463188489@nixpkgs.nixlore.dev>
In-Reply-To: <84545.patch.903f310795b5@nixpkgs.nixlore.dev>
References: <84545@nixpkgs.nixlore.dev> <84545.patch.903f310795b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84545#discussion_r463188489
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/timezonemap/default.nix b/pkgs/development/libraries/timezonemap/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  configureFlags = [
> +    "CFLAGS=-Wno-error"
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"
> +  ];
> +
> +  installFlags = [
> +    "sysconfdir=\${out}/etc"

```suggestion
    "sysconfdir=${placehoulder "out"}/etc"
```
