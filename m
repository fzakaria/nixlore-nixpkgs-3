From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Sun, 12 Apr 2020 21:02:59 +0000
Message-ID: <85103.rc407251820@nixpkgs.nixlore.dev>
In-Reply-To: <85103.patch.f173b808ed9e@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev> <85103.patch.f173b808ed9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#discussion_r407251820
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -120,6 +120,9 @@ stdenv.mkDerivation rec {
>      updateScript = gnome3.updateScript {
>        packageName = pname;
>      };
> +    propagateEnv = {
> +      GIO_EXTRA_MODULES = "%out%/lib/gio/modules"

```suggestion
      GIO_EXTRA_MODULES = "%out%/lib/gio/modules";
```

Minor mistake causing ofborg to cry ;)
