From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpmyroom: init at 11.1.0.0508
Date: Tue, 03 Sep 2019 16:02:37 +0000
Message-ID: <63125.rc320354229@nixpkgs.nixlore.dev>
In-Reply-To: <63125.patch.86ddab8e70a9@nixpkgs.nixlore.dev>
References: <63125@nixpkgs.nixlore.dev> <63125.patch.86ddab8e70a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63125#discussion_r320354229
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hpmyroom/default.nix b/pkgs/applications/networking/hpmyroom/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    mv usr $out
> +
> +    runHook postInstall
> +  '';
> +
> +  qtWrapperArgs = [
> +    ''--prefix QT_XKB_CONFIG_ROOT : "${xorg.xkeyboardconfig}/share/X11/xkb"''

```suggestion
    "--prefix QT_XKB_CONFIG_ROOT : '${xorg.xkeyboardconfig}/share/X11/xkb'"
```
