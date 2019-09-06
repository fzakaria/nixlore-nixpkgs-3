From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Fri, 06 Sep 2019 02:05:14 +0000
Message-ID: <43150.rc321551508@nixpkgs.nixlore.dev>
In-Reply-To: <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev> <43150.patch.463377597b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#discussion_r321551508
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.xml b/doc/languages-frameworks/gnome.xml
> @@ -0,0 +1,365 @@
> [...]
> +   You can also pass additional arguments to <literal>makeWrapper</literal>
> +   using <literal>gappsWrapperArgs</literal> in <literal>preFixup</literal>
> +   hook:
> +<programlisting>
> +preFixup = ''
> +  gappsWrapperArgs+=(
> +    # Thumbnailers
> +    --prefix XDG_DATA_DIRS : "${gdk_pixbuf}/share"

```suggestion
    --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
```
