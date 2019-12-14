From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sat, 14 Dec 2019 10:33:23 +0000
Message-ID: <74562.rc357910014@nixpkgs.nixlore.dev>
In-Reply-To: <74562.rc357862386@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.rc357862386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357910014
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    glib
> +    pygobject3
> +    pycairo
> +    gtk3
> +    gobject-introspection

Seems like moving these causes things...

with wrapGAppsHook

![screenshot](https://user-images.githubusercontent.com/7735145/70847497-69931b00-1e65-11ea-842d-9726df98bb2a.png)

when it's not propagated, just nativeBuildInputs

![screenshot](https://user-images.githubusercontent.com/7735145/70847506-7d3e8180-1e65-11ea-842e-4f34608fb4bd.png)

Kinda feel like touching these is always going to blow up
