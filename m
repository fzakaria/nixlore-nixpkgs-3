From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: doc: implement #12542
Date: Sun, 23 Sep 2018 04:18:34 +0000
Message-ID: <46193.rc219687989@nixpkgs.nixlore.dev>
In-Reply-To: <46193.patch.0f3b89bbedc1@nixpkgs.nixlore.dev>
References: <46193@nixpkgs.nixlore.dev> <46193.patch.0f3b89bbedc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46193#discussion_r219687989
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -66,6 +130,22 @@ let cfg = config.documentation; in
> [...]
> +        description = ''
> +          Whether to install NixOS's own documentation.
> +          <itemizedlist>
> +          <listitem><para>This includes man pages like
> +                    <citerefentry><refentrytitle>configuration.nix</refentrytitle>
> +                    <manvolnum>5</manvolnum></citerefentry> if <option>man.enable</option> is
> +                    set.</para></listitem>
> +          <listitem><para>This includes HTML manual and <command>nixos-help</command> script if

I think this should be phrased "This includes **the** HTML manual and **the** nixos-help [...]". Additionally, the end-user wouldn't care much whether it is a script or a binary. "the nixos-help **command**" represents better what the end-user would use; a command.

(The previous sentence "This includes man pages like [...]", though is fine without adding "the".)
