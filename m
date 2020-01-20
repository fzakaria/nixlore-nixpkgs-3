From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Mon, 20 Jan 2020 19:07:01 +0000
Message-ID: <78051.rc368692368@nixpkgs.nixlore.dev>
In-Reply-To: <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev> <78051.patch.2513c143329f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#discussion_r368692368
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pkgconfig
> +    # doc generation
> +    gnome-doc-utils
> +    libxslt libxml2
> +  ];
> +
> +  buildInputs = [
> +    gnome3.gnome-common

I didn't need gnome-common to build this, and given that's completely deprecated we shouldn't use it.
(plus it's not a library)
