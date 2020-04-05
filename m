From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sun, 05 Apr 2020 01:35:44 +0000
Message-ID: <84232.rc403624298@nixpkgs.nixlore.dev>
In-Reply-To: <84232.rc403619347@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev> <84232.rc403619347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#discussion_r403624298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14053,9 +14053,26 @@ in
> [...]
> +      inherit gtk3;
> +      inherit (gst_all_1) gstreamer gst-plugins-base;
> +      inherit llvmPackages_5;
> +    });
> +
> +  libsForQt514 = recurseIntoAttrs (lib.makeScope qt514.newScope mkLibsForQt5);
> +
>    # TODO bump to 5.12 on darwin once it's not broken

I don't know where the qt version for darwin is set, and I don't have a darwin machine to test this on.
