From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-fillets-ng: install desktop file
Date: Tue, 12 Jan 2021 11:54:40 +0000
Message-ID: <86912.rc555716024@nixpkgs.nixlore.dev>
In-Reply-To: <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
References: <86912@nixpkgs.nixlore.dev> <86912.patch.ffdc3dc13f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86912#discussion_r555716024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fish-fillets-ng/default.nix b/pkgs/games/fish-fillets-ng/default.nix
> @@ -10,18 +11,34 @@ stdenv.mkDerivation rec {
> [...]
>      inherit version;
>      description = ''A puzzle game'';
> -    license = stdenv.lib.licenses.gpl2Plus;
> -    maintainers = [stdenv.lib.maintainers.raskin];
> -    platforms = stdenv.lib.platforms.linux;
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [ lib.maintainers.raskin ];
> +    platforms = lib.platforms.linux;

```suggestion
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ raskin ];
    platforms = platforms.linux;
```
