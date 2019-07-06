From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sat, 06 Jul 2019 14:29:18 +0000
Message-ID: <64166.rc300832918@nixpkgs.nixlore.dev>
In-Reply-To: <64166.patch.f0c32d1fecb9@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.patch.f0c32d1fecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300832918
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +, redisSupport ? true, redis, hiredis
> +, rustSupport ? true, rustc, cargo
> +}:
> +
> +let
> +
> +  libmagic = file;
> +  hyperscanSupport = stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";

```suggestion
  hyperscanSupport = stdenv.isLinux;
```
?
