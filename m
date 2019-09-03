From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Tue, 03 Sep 2019 02:45:18 +0000
Message-ID: <67957.rc320074211@nixpkgs.nixlore.dev>
In-Reply-To: <67957.rc320067653@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev> <67957.rc320067653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#discussion_r320074211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-networking/default.nix b/pkgs/development/libraries/glib-networking/default.nix
> @@ -1,49 +1,93 @@
> [...]
> +    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
> +  ];
> +
> +  postFixup = ''
> +    find "$installedTests/libexec" -type f -executable -print0 \
> +      | while IFS= read -r -d "" file; do
> +      echo "Wrapping program '$file'"
> +      wrapProgram "$file" --prefix GIO_EXTRA_MODULES : "$out/lib/gio/modules"

> I do have notes locally on some things I wanted to add to #43150 but documentation writing escapes me also.

I guess I will try to work on I today.

> Though it would be good, just even as a start, to merge the parts about wrapGAppsHook which I believe was your original intent with this. 

Yeah keeping the scope narrow will make it easier to consider it mergeable. It is just bad that the wrapper connects so much stuff.

> When you say "it has apps in the name", it's confusing when it would be used for executables in a library?

For me, an app is primarily a graphical program that a person can use to carry out some task. Though there can be console apps for which we would not want to depend on GTK either. I would not consider such helper of library to be an app.
