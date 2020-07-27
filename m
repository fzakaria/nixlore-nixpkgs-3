From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Mon, 27 Jul 2020 20:24:12 +0000
Message-ID: <76794.rc461147683@nixpkgs.nixlore.dev>
In-Reply-To: <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461147683
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -27,34 +27,59 @@
> [...]
> +   </para>
> +
> +<programlisting>self: super:
> +{
> +  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
> +    meta = oldAttrs.meta // { outputsToInstall = [ "out" "info" ]; };
> +  });
> +}

It would be nice to change this to showing how to add `info` instead of overriding the existing outputs. `coreutils` doesn't currently have a `man` output (which is a shame, I'd like to be able to get the GNU coreutils manpages since darwin has the FreeBSD ones), but many other packages do so we shouldn't accidentally instruct the user to throw that away.
```suggestion
    The only recourse to select an output with <command>nix-env</command> is to override the package's <varname>meta.outputsToInstall</varname>, using the functions described in <xref linkend="chap-overrides" />. For example, the following overlay adds the <literal>"info"</literal> output for the <varname>coreutils</varname> package:
   </para>

<programlisting>self: super:
{
  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
    meta = oldAttrs.meta // { outputsToInstall = oldAttrs.meta.outputsToInstall or [ "out" ] ++ [ "info" ]; };
  });
}
```
