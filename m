From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 17:54:51 +0000
Message-ID: <87083.rc420982391@nixpkgs.nixlore.dev>
In-Reply-To: <87083.patch.2f3d37659570@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev> <87083.patch.2f3d37659570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#discussion_r420982391
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter-common/default.nix b/pkgs/misc/cups/drivers/cnijfilter-common/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  libxml2
> +}:
> +let
> +  mkDriverPackage = import ./generic.nix
> +    { inherit stdenv autoconf automake libtool glib; };
> +in {
> +  cnijfilter-3_80 = mkDriverPackage [
> +    { id = "401"; model = "mp430"; }

```suggestion
    { id = "401"; model = "mp230"; }
```

That fixes the build error. No idea why it worked in the shell.
