From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] document nix-env bug relating to multiple output installation
Date: Wed, 29 Jul 2020 00:49:10 +0000
Message-ID: <76794.c665367275@nixpkgs.nixlore.dev>
In-Reply-To: <76794@nixpkgs.nixlore.dev>
References: <76794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76794#issuecomment-665367275
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball, I don't remember much about this PR. I skimmed through your
recommendations, and they make sense. At this point, you know more about
the topic than I do, so you'd probably be the most appropriate person to
take this forward.

On Mon, Jul 27, 2020, 4:26 PM Lily Ballard <notifications@github.com> wrote:

> *@lilyball* commented on this pull request.
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461131364>:
>
> > @@ -27,34 +27,59 @@
>
>    <title>Installing a split package</title>
>
>
>
>    <para>
>
> -   When installing a package via <varname>systemPackages</varname> or <command>nix-env</command> you have several options:
>
> +   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L289">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.
>
>
> Linking to a particular line of the master ref risks the reference going
> stale. You can press y on GitHub to canonicalize the current URL, which
> will change it to a blob reference so the line number will always be
> accurate, at the cost of the linked file not necessarily reflecting what's
> in master anymore. We should probably canonicalize this.
>
> Note that since this PR was submitted, the referenced line number is in
> fact no longer accurate. The new correspond line number is 310, though we
> can go ahead and select the whole range too.
> ⬇️ Suggested change
>
> -   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/make-derivation.nix#L289">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.
>
> +   When installing a package with multiple outputs, the package's <varname>meta.outputsToInstall</varname> attribute determines which outputs are actually installed. <varname>meta.outputsToInstall</varname> is a list whose <link xlink:href="https://github.com/NixOS/nixpkgs/blob/f1680774340d5443a1409c3421ced84ac1163ba9/pkgs/stdenv/generic/make-derivation.nix#L310-L320">default installs binaries and the associated man pages</link>. The following sections describe ways to install different outputs.
>
>
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461133666>:
>
> >    </para>
>
>
>
> -  <itemizedlist>
>
> -   <listitem>
>
> -    <para>
>
> -     You can install particular outputs explicitly, as each is available in the Nix language as an attribute of the package. The <varname>outputs</varname> attribute contains a list of output names.
>
>
> This sentence seems useful, especially since this is the introduction to
> split packages
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461137301>:
>
> > -   </listitem>
>
> -   <listitem>
>
> -    <para>
>
> -     You can let it use the default outputs. These are handled by <varname>meta.outputsToInstall</varname> attribute that contains a list of output names.
>
> -    </para>
>
> +  <section xml:id="sec-multiple-outputs-installing-nixos">
>
> +   <title>Selecting outputs to install via NixOS</title>
>
> +
>
> +   <para>
>
> +    NixOS provides two ways to select the outputs to install for packages listed in <varname>environment.systemPackages</varname>:
>
> +   </para>
>
> +
>
> +   <itemizedlist>
>
> +    <listitem>
>
> +     <para>
>
> +      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install for <literal>info</literal> documentation or debug symbols for all packages.
>
>
> ⬇️ Suggested change
>
> -      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install for <literal>info</literal> documentation or debug symbols for all packages.
>
> +      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install <literal>info</literal> documentation or debug symbols for all packages.
>
>
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461138141>:
>
> > +  <section xml:id="sec-multiple-outputs-installing-nixos">
>
> +   <title>Selecting outputs to install via NixOS</title>
>
> +
>
> +   <para>
>
> +    NixOS provides two ways to select the outputs to install for packages listed in <varname>environment.systemPackages</varname>:
>
> +   </para>
>
> +
>
> +   <itemizedlist>
>
> +    <listitem>
>
> +     <para>
>
> +      The configuration option <varname>environment.extraOutputsToInstall</varname> is appended to each package's <varname>meta.outputsToInstall</varname> attribute to determine the outputs to install. It can for example be used to install for <literal>info</literal> documentation or debug symbols for all packages.
>
> +     </para>
>
> +    </listitem>
>
> +    <listitem>
>
> +     <para>
>
> +      The outputs can be listed as packages in <varname>environment.systemPackages</varname>. For example, the <literal>"out"</literal> and <literal>"info"</literal> outputs for the <varname>coreutils</varname> package can be installed by including <varname>coreutils</varname> and <varname>coreutils.info</varname> in <varname>environment.systemPackages</varname>.
>
>
> The fact that outputs are vended as attributes on the package hasn't been
> explained yet. That happens in the next section *Using a split package*.
> We may need to pull that first sentence from that section up to this
> section (not inside this list item, but in the intro paragraph, perhaps
> right after explaining the outputs attribute).
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461138603>:
>
> >      <para>
>
> -     NixOS provides configuration option <varname>environment.extraOutputsToInstall</varname> that allows adding extra outputs of <varname>environment.systemPackages</varname> atop the default ones. It's mainly meant for documentation and debug symbols, and it's also modified by specific options.
>
> +     installs the <literal>"out"</literal> output (<varname>coreutils.meta.outputsToInstal</varname> is <literal>[ "out" ]</literal>) instead of the requested <literal>"info"</literal>.
>
>
> ⬇️ Suggested change
>
> -     installs the <literal>"out"</literal> output (<varname>coreutils.meta.outputsToInstal</varname> is <literal>[ "out" ]</literal>) instead of the requested <literal>"info"</literal>.
>
> +     installs the <literal>"out"</literal> output (<varname>coreutils.meta.outputsToInstall</varname> is <literal>[ "out" ]</literal>) instead of the requested <literal>"info"</literal>.
>
>
> ------------------------------
>
> In doc/stdenv/multiple-output.xml
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461147683>:
>
> > +    The only recourse to select an output with <command>nix-env</command> is to override the package's <varname>meta.outputsToInstall</varname>, using the functions described in <xref linkend="chap-overrides" />. For example, the following overlay installs the <literal>"out"</literal> and <literal>"info"</literal> outputs for the <varname>coreutils</varname> package:
>
> +   </para>
>
> +
>
> +<programlisting>self: super:
>
> +{
>
> +  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
>
> +    meta = oldAttrs.meta // { outputsToInstall = [ "out" "info" ]; };
>
> +  });
>
> +}
>
>
> It would be nice to change this to showing how to add info instead of
> overriding the existing outputs. coreutils doesn't currently have a man
> output (which is a shame, I'd like to be able to get the GNU coreutils
> manpages since darwin has the FreeBSD ones), but many other packages do so
> we shouldn't accidentally instruct the user to throw that away.
> ⬇️ Suggested change
>
> -    The only recourse to select an output with <command>nix-env</command> is to override the package's <varname>meta.outputsToInstall</varname>, using the functions described in <xref linkend="chap-overrides" />. For example, the following overlay installs the <literal>"out"</literal> and <literal>"info"</literal> outputs for the <varname>coreutils</varname> package:
>
> -   </para>
>
> -
>
> -<programlisting>self: super:
>
> -{
>
> -  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
>
> -    meta = oldAttrs.meta // { outputsToInstall = [ "out" "info" ]; };
>
> -  });
>
> -}
>
> +    The only recourse to select an output with <command>nix-env</command> is to override the package's <varname>meta.outputsToInstall</varname>, using the functions described in <xref linkend="chap-overrides" />. For example, the following overlay adds the <literal>"info"</literal> output for the <varname>coreutils</varname> package:
>
> +   </para>
>
> +
>
> +<programlisting>self: super:
>
> +{
>
> +  coreutils = super.coreutils.overrideAttrs (oldAttrs: {
>
> +    meta = oldAttrs.meta // { outputsToInstall = oldAttrs.meta.outputsToInstall or [ "out" ] ++ [ "info" ]; };
>
> +  });
>
> +}
>
>
> ------------------------------
>
> In pkgs/stdenv/generic/make-derivation.nix
> <https://github.com/NixOS/nixpkgs/pull/76794#discussion_r461148481>:
>
> > @@ -287,7 +287,8 @@ in rec {
>
>            name = attrs.name or "${attrs.pname}-${attrs.version}";
>
>
>
>            # If the packager hasn't specified `outputsToInstall`, choose a default,
>
> -          # which is the name of `p.bin or p.out or p`;
>
> +          # which is the name of `p.bin or p.out or p` along with `p.man` when
>
> +          # present;
>
>            # if he has specified it, it will be overridden below in `// meta`.
>
>
> Since you're editing this, can we remove the unnecessarily gendered
> pronoun here?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/76794#pullrequestreview-456087465>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAC5LGX77T3EDDUNTBEQRUTR5XPFTANCNFSM4KB4LVKQ>
> .
>
