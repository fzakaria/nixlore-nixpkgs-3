From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Sat, 15 Aug 2020 14:34:00 +0000
Message-ID: <76794.rc470996181@nixpkgs.nixlore.dev>
In-Reply-To: <76794.rc461133666@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.rc461133666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r470996181
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -27,34 +27,59 @@
> [...]
> -   When installing a package via <varname>systemPackages</varname> or <command>nix-env</command> you have several options:
> +   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L289">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.
>    </para>
> 
> -  <itemizedlist>
> -   <listitem>
> -    <para>
> -     You can install particular outputs explicitly, as each is available in the Nix language as an attribute of the package. The <varname>outputs</varname> attribute contains a list of output names.

I have added a paragraph in https://github.com/NixOS/nixpkgs/pull/76794/commits/1b6a8fd5624fd2e6b27fddd72f1af5d6ea13fcd5 to address this concern.
