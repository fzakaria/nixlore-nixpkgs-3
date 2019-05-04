From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates staging
Date: Sat, 04 May 2019 05:31:27 +0000
Message-ID: <60906.rc280969919@nixpkgs.nixlore.dev>
In-Reply-To: <60906@nixpkgs.nixlore.dev>
References: <60906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60906#discussion_r280969919
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -141,6 +141,7 @@ _multioutDocs() {
>      moveToOutput share/doc "${!outputDoc}"
>      moveToOutput share/gtk-doc "${!outputDevdoc}"
>      moveToOutput share/devhelp/books "${!outputDevdoc}"
> +    moveToOutput share/devhelp/references "${!outputDevdoc}"

Do you have a reference for this path? It does not seem to be used by Devhelp:

https://gitlab.gnome.org/GNOME/devhelp/blob/3.32.0/devhelp/dh-book-list-builder.c#L160-161
