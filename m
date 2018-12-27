From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.5.0 -> 1.6.0
Date: Thu, 27 Dec 2018 17:50:55 +0000
Message-ID: <52982.rc244197845@nixpkgs.nixlore.dev>
In-Reply-To: <52982.patch.6621b92ad145@nixpkgs.nixlore.dev>
References: <52982@nixpkgs.nixlore.dev> <52982.patch.6621b92ad145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52982#discussion_r244197845
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -1,31 +1,42 @@
> [...]
>  
> -  cargoSha256 = "1cngcacsbzijs55k4kz8fidki3p8jblk3v5s21hjsn4glzjdbkmm";
> +  cargoSha256 = "1khknf1bjs80cc2n4jnpilf8cc15crykhhyvvff6q4ay40353gr6";
>  
> -  postInstall = lib.optionalString enableAlsaUtils ''
> -    wrapProgram $out/bin/dwm-status --prefix "PATH" : "${binPath}"
> -  '';
> +  postInstall =

```suggestion
   postInstall = lib.optionalString (bins != []) "...";
```
