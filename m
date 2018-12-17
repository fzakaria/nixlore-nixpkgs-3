From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easystroke: init at unstable-2016-07-05
Date: Mon, 17 Dec 2018 18:36:29 +0000
Message-ID: <52424.rc242266169@nixpkgs.nixlore.dev>
In-Reply-To: <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
References: <52424@nixpkgs.nixlore.dev> <52424.patch.14bf75f38a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52424#discussion_r242266169
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      # Add tray icon option to toggle easystroke on/off
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/add-toggle-option.patch?h=easystroke-git";
> +      sha256 = "02bfd3bfvg7awid4l46jslwsqab7kc01gkjg8vfpjvb2h4aak30i";
> +    })
> +  ];
> +
> +  installPhase = ''
> +    make install PREFIX=$out

You can use `installFlags` or `makeFlags` instead of overriding the whole command and forgetting to run pre/post hooks.
