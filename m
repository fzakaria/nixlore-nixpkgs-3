From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pelican-panel: update + pelican-wings: update
Date: Fri, 11 Dec 2026 11:30:54 +0000
Message-ID: <600723.rc4887053720@nixpkgs.nixlore.dev>
In-Reply-To: <600723.rc4886919726@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev> <600723.rc4886919726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723#discussion_r4887053720
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211113054.QGKkoLFi4266WWRXy6sR16dqkkrx3oxlJSo3yCjqwz4@z>

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -5,47 +5,29 @@
> [...]
> -  stdenvNoCC,
>    yarnConfigHook,
> -  nix-update-script,
>    dataDir ? "/var/lib/pelican-panel",
>    enablePlugins ? false,
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +php85.buildComposerProject2 (finalAttrs: {

What about a 

```nix
{
  ...,
  php85,
  php ? php85
}: 
php.buildComposerProject2 {
  // ...
  passthru = { inherit php; };
}
```

which would allow overriding the php version more easily?
