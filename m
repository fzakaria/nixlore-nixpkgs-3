From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sun, 26 Aug 2018 22:14:29 +0000
Message-ID: <39329.rc212840525@nixpkgs.nixlore.dev>
In-Reply-To: <39329.patch.f1979dc07578@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev> <39329.patch.f1979dc07578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#discussion_r212840525
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -200,6 +200,21 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
> [...]
> +     changed to 18.09 or higher. For <literal>system.stateVersion = "18.03"</literal> or lower
> +     the old behavior is preserved.
> +    </para>
> +    <itemizedlist>
> +     <listitem>
> +      <para>
> +        If predictable interface names are enabled (<literal>networking.usePredictableInterfaceNames = true </literal>), interfaces are already renamed in Stage 1 (initrd).
> +        <emphasis role="strong">This may break existing configurations that require networking in Stage 1 (initrd) to boot. In the worst case, your system may become unbootable.</emphasis> Before updating <literal>stateVersion</literal> to 18.09 or higher, make sure your configuration is not affected.

The last bit

> Before updating <literal>stateVersion</literal> to 18.09 or higher, make sure your configuration is not affected.

is redundant because of the previous paragraph; the opening paragraph of that section. I'm not specifically against keeping it, but I think removing redundant phrases in the release notes is important; they may be long! (They are probably still incomplete, we'll see in the coming days.)
