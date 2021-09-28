From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Tue, 28 Sep 2021 12:45:53 +0000
Message-ID: <81172.rc717537667@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc711026006@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc711026006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r717537667
X-GitHub-Login: superherointj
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

@euank How do you think this is going to impact K3s?
