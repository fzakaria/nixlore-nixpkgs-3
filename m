From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.paperwm: init at 36.0
Date: Thu, 05 Mar 2020 14:00:59 +0000
Message-ID: <81785.rc388310612@nixpkgs.nixlore.dev>
In-Reply-To: <81785.patch.967c4ad50593@nixpkgs.nixlore.dev>
References: <81785@nixpkgs.nixlore.dev> <81785.patch.967c4ad50593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81785#discussion_r388310612
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/paperwm/default.nix b/pkgs/desktops/gnome-3/extensions/paperwm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "paperwm";
> +    repo = "PaperWM";
> +    rev = version;
> +    sha256 = "1qry75f696pgmd9yzqvwhq5h6cipin2fvk7h881g29cjcpxim37a";
> +  };
> +
> +  uuid = "paperwm@hedning:matrix.org";
> +

The build phase doesn't do anything as upstream ships compiled schemas.
```suggestion

   dontBuild = true;
```
