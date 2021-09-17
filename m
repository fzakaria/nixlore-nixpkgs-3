From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Fri, 17 Sep 2021 12:56:04 +0000
Message-ID: <81172.rc711031917@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc711026006@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc711026006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r711031917
X-GitHub-Login: misuzu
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

Kubernetes doesn't have dependency on ipset.
