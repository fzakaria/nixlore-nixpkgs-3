From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Tue, 20 Feb 2018 22:13:27 +0000
Message-ID: <35245.rc169477619@nixpkgs.nixlore.dev>
In-Reply-To: <35245.patch.583ce2b1a95c@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev> <35245.patch.583ce2b1a95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#discussion_r169477619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11319,6 +11319,38 @@ in {
> [...]
> +#      self.pygobject3
> +#      pkgs.gobjectIntrospection
> +#      pkgs.makeWrapper
> +#      pkgs.gtk3
> +#    ];
> +#
> +#
> +    propagatedBuildInputs = [ self.pygobject3 self.dbus-python pkgs.gtk3 pkgs.gobjectIntrospection ];

Are you sure about `gtk3` in `propagedBuildInputs`? It looks like it only uses Python libraries and gtk3 does not contain any.
