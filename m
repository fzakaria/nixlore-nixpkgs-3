From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifi-password: init at 0.1.0
Date: Mon, 09 Sep 2019 19:56:14 +0000
Message-ID: <68373.rc322425431@nixpkgs.nixlore.dev>
In-Reply-To: <68373.patch.6d7862505070@nixpkgs.nixlore.dev>
References: <68373@nixpkgs.nixlore.dev> <68373.patch.6d7862505070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68373#discussion_r322425431
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/wifi-password/default.nix b/pkgs/os-specific/darwin/wifi-password/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/rauchg/wifi-password;
> +    description = "Get the password of the wifi you're on";
> +    platforms = stdenv.lib.platforms.darwin;
> +    license = stdenv.lib.licenses.mit;
> +    maintainer = stdenv.lib.maintainers.nikitavoloboev;

```suggestion
    maintainers = [ stdenv.lib.maintainers.nikitavoloboev ];
```
maintainers should be a list, iirc.
