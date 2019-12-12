From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cinnamon.xapps: init at 1.6.8
Date: Thu, 12 Dec 2019 21:05:48 +0000
Message-ID: <75138.rc357370629@nixpkgs.nixlore.dev>
In-Reply-To: <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
References: <75138@nixpkgs.nixlore.dev> <75138.patch.580a6f492abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75138#discussion_r357370629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    gobject-introspection
> +    cinnamon.xapps
> +    polkit
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace "xapp/os.py" --replace "/usr/bin/pkexec" "${polkit}/bin/pkexec"
> +    '';

```suggestion
  '';
```
