From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 13:42:06 +0000
Message-ID: <74562.rc357979784@nixpkgs.nixlore.dev>
In-Reply-To: <74562.r332264724@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.r332264724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357979784
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  strictDeps = false;
> +
> +  preDistPhases = "fixupIconPath";
> +
> +  fixupIconPath = ''
> +    pickLoc=$(echo "$out/lib/python"*"/site-packages/pick")

```suggestion
    pickLoc="$out/${python.sitePackages}/pick"
```

Though even better would be figuring out how does snap do this. I doubt they use hacks like this.
