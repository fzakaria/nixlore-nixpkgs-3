From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 18:27:53 +0000
Message-ID: <66482.rc312749570@nixpkgs.nixlore.dev>
In-Reply-To: <66482.rc312748240@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev> <66482.rc312748240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312749570
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
> @@ -403,6 +403,26 @@
> [...]
> +      two-digit number and a dash to simplify the ordering of the files.
> +    </para>
> +   </listitem>
> +   <listitem>
> +     <para>
> +       We now install the sysctl snippets shipped with systemd. Apart from some loose reverse path
> +       filtering and source routing filtering, this enables <literal>fq_codel</literal> as a packet
> +       scheduler to fight bufferbloat, and configures <literal>systemd-coredump</literal> properly.

About the rp_filter option from above comment: systemd sets `net.ipv4.conf.all.rp_filter` to `2` by default, which does enable some reverse path filtering, while we currently don't do any reverse path filtering at all. On hardened and google-compute-config, we set it to `1` (strict).

Detailled explanation about the options:
 - 0 No source address validation is performed and any packet is forwarded to the destination network
 - 1 Strict Mode as defined in RFC 3074. Each incoming packet to a router is tested against the routing table and if the interface that the packet is received on is not the best return path for the packet then the packet is dropped.
 - 2 Loose mode as defines in RFC 3074 Loose Reverse Path. Each incoming packet is tested against the route table and the packet is dropped if the source address is not routable through any interface. The allows for asymmetric routing where the return path may not be the same as the source path.

As a lot of distros enabled the systemd sysctls, they enabled loose reverse path filtering, so I thought it should be fine to do so too. Same goes for `net.ipv4.conf.all.accept_source_route = 0`.

I didn't want to explicitly list every option currently set in `${systemd}/example/sysctl.d/50-default.conf` - only the fact that we now apply these options, plus some broad summary about what's changed, so people are aware when reading release notes.
