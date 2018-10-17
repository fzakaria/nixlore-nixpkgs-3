From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 17 Oct 2018 23:48:28 +0000
Message-ID: <43133.rc226130157@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r226130157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  mesonFlags = [
> +    "-Dbus_type=session"
> +    "-Dextension=desktop"
> +  ];
> +
> +  LC_ALL = "en_US.UTF-8";
> +
> +  patches = [ ./conf.patch ./plugin-load-env.patch ];

Could you split this into multiple lines? It will make the diffs cleaner.
