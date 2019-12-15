From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 13:44:24 +0000
Message-ID: <74562.rc357979921@nixpkgs.nixlore.dev>
In-Reply-To: <74562.r332264724@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.r332264724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357979921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook
> +  ];
> +
> +  strictDeps = false;
> +
> +  preDistPhases = "fixupIconPath";

```suggestion
  preDistPhases = [ "fixupIconPath" ];
```
