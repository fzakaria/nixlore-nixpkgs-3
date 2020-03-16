From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] libnma: init at 1.8.28
Date: Mon, 16 Mar 2020 02:40:54 +0000
Message-ID: <82699.rc392758814@nixpkgs.nixlore.dev>
In-Reply-To: <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
References: <82699@nixpkgs.nixlore.dev> <82699.patch.2b77be7cd7c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82699#discussion_r392758814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/libnma/default.nix b/pkgs/tools/networking/network-manager/libnma/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://gitlab.gnome.org/GNOME/libnma";
> +    description = "NetworkManager UI utilities (libnm version)";
> +    license = licenses.gpl2;
> +    maintainers = gnome3.maintainers;

Might want to use https://github.com/NixOS/nixpkgs/pull/82705:

```suggestion
    maintainers = teams.gnome.members;
```
