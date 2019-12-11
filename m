From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 11 Dec 2019 22:09:12 +0000
Message-ID: <75054.rc356861698@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc356859065@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc356859065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r356861698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    chmod +x $out/share/dupeguru/run.py
> +    runHook postInstall
> +  '';
> +
> +  doCheck = false;
> +
> +  postFixup = ''
> +    wrapQtApp $out/bin/dupeguru

Though I actually recommend the following to avoid double wrapping.

```
  dontWrapQtApps = true;

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```
