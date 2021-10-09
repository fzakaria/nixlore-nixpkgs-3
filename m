From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sat, 09 Oct 2021 20:51:04 +0000
Message-ID: <81172.rc725535476@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc711026006@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc711026006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r725535476
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -265,6 +271,15 @@
> [...]
>      <title>Backward Incompatibilities</title>
>      <itemizedlist>
> +      <listitem>
> +        <para>
> +          Since <literal>iptables</literal> now use
> +          <literal>nf_tables</literal> backend and
> +          <literal>ipset</literal> doesn’t support it, some applications
> +          (ferm, shorewall, firehol, k3s) may have limited

So https://github.com/NixOS/nixpkgs/pull/81172/files#diff-642e503e5465aa3a3a527428d0267d2f3334674d04d621dcacede29ad08abe6bR108 shouldn't list k3s?
