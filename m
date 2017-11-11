From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 08:26:19 +0000
Message-ID: <31094.rc150378420@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc150377596@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc150377596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150378420
X-GitHub-Login: lukateras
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

`python3BuildEnv` pulls in `glib.dev` (that we only need at build time), and `python3Runtime` doesn't. There are no shebangs to patch, which is why this works. The only occurence of Python is patched above:

```
substituteInPlace setup/ibus-setup.in --subst-var-by PYTHON ${python3Runtime}/bin/python
```

As for `PATH`,  `nativeBuildInputs` takes precedence over `buildInputs`. Semantically `python3Runtime` is a build input, which is why I list it as such. If you don't like it, or if it's confusing, I can drop it off the list.
