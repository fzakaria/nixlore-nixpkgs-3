From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sun, 18 Aug 2019 21:34:15 +0000
Message-ID: <66796.rc315003353@nixpkgs.nixlore.dev>
In-Reply-To: <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev> <66796.patch.39028ee8a760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#discussion_r315003353
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -157,17 +154,23 @@ buildPythonApplication rec {
> [...]
> -
>        # copy the manual into $doc
>        cp -r ${manual}/share/doc/anki/html $doc/share/doc/anki
>      '';
>  
> +    dontWrapQtApps = true;
> +    makeWrapperArgs = [
> +        ''--prefix PATH ':' "${lame}/bin:${mplayer}/bin"''

Should we use the same string type for both array elements?

```suggestion
        "--prefix PATH ':' ${lame}/bin:${mplayer}/bin"
```
