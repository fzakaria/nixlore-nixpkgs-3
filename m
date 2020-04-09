From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] herbstluftwm: 0.7.2 -> 0.8.1
Date: Thu, 09 Apr 2020 22:14:22 +0000
Message-ID: <84853.rc406507168@nixpkgs.nixlore.dev>
In-Reply-To: <84853.patch.2af9e07c0850@nixpkgs.nixlore.dev>
References: <84853@nixpkgs.nixlore.dev> <84853.patch.2af9e07c0850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84853#discussion_r406507168
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,23 +1,22 @@
> [...]
> -    substituteInPlace config.mk \
> -      --replace "/usr/local" "$out" \
> -      --replace "/etc" "$out/etc" \
> -      --replace "/zsh/functions/Completion/X" "/zsh/site-functions" \
> -      --replace "/usr/share" "\$(PREFIX)/share"
> +  outputs = [ "out" "doc" "man" ];
> +
> +  preConfigure = ''

I think it's more idiomatic to do the following:

```nix
cmakeFlags = [
    "-DCMAKE_INSTALL_SYSCONF_PREFIX=${placeholder "out"}/etc"
];
```

(Make sure it actually does what it should, though; I could be wrong.)

EDIT: changed to `placeholder "out"` because cmakeFlags ~~might~~ does not expand bash variables.
