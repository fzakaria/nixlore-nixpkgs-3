From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Sat, 15 Aug 2020 14:34:40 +0000
Message-ID: <76794.rc470996237@nixpkgs.nixlore.dev>
In-Reply-To: <76794.rc461138141@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev> <76794.rc461138141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#discussion_r470996237
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/multiple-output.xml b/doc/stdenv/multiple-output.xml
> @@ -27,34 +27,59 @@
> [...]
> +    <listitem>
> +     <para>
> +      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install for <literal>info</literal> documentation or debug symbols for all packages.
> +     </para>
> +    </listitem>
> +    <listitem>
> +     <para>
> +      The outputs can be listed as packages in <varname>environment.systemPackages</varname>. For example, the <literal>"out"</literal> and <literal>"info"</literal> outputs for the <varname>coreutils</varname> package can be installed by including <varname>coreutils</varname> and <varname>coreutils.info</varname> in <varname>environment.systemPackages</varname>.

I have added a paragraph in https://github.com/NixOS/nixpkgs/pull/76794/commits/1b6a8fd5624fd2e6b27fddd72f1af5d6ea13fcd5 to address this concern.
