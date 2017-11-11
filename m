From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 07:46:21 +0000
Message-ID: <31094.rc150377596@nixpkgs.nixlore.dev>
In-Reply-To: <31094.patch.61bb8115c5b3@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.patch.61bb8115c5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150377596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -1,129 +1,142 @@
> [...]
> +    gdk_pixbuf
> +    gobjectIntrospection
> +    gtk2
> +    gtk3
> +    isocodes
> +    json_glib
> +    libnotify
> +    python3Runtime

Both here and in `nativeBuildInputs` is a Python env. What is the reason for that, and how is that working? Say patchShebangs patches Python shebangs, to which env will it rewrite them?
