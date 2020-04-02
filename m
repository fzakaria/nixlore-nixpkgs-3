From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: build against jre_headless
Date: Thu, 02 Apr 2020 06:40:25 +0000
Message-ID: <84075.rc402083218@nixpkgs.nixlore.dev>
In-Reply-To: <84075.patch.9b540ccd6dc4@nixpkgs.nixlore.dev>
References: <84075@nixpkgs.nixlore.dev> <84075.patch.9b540ccd6dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84075#discussion_r402083218
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
> @@ -26,9 +27,13 @@ stdenv.mkDerivation {
> [...]
> -    homepage    = "https://minecraft.net";
> -    license     = stdenv.lib.licenses.unfreeRedistributable;
> -    platforms   = stdenv.lib.platforms.unix;
> -    maintainers = with stdenv.lib.maintainers; [ thoughtpolice tomberek costrouc];
> +    homepage = "https://minecraft.net";
> +    license = stdenv.lib.licenses.unfreeRedistributable;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = with stdenv.lib.maintainers; [

```suggestion
    maintainers = with maintainers; [
```
