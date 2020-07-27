From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Mon, 27 Jul 2020 20:04:08 +0000
Message-ID: <76794.rc461137301@nixpkgs.nixlore.dev>
In-Reply-To: <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.patch.611258f063f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461137301
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -27,34 +27,59 @@
> [...]
> +   <para>
> +    NixOS provides two ways to select the outputs to install for packages listed in <varname>environment.systemPackages</varname>:
> +   </para>
> +
> +   <itemizedlist>
> +    <listitem>
> +     <para>
> +      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install for <literal>info</literal> documentation or debug symbols for all packages.

```suggestion
      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install <literal>info</literal> documentation or debug symbols for all packages.
```
