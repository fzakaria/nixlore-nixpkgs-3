From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Actually fix partitioning instructions.
Date: Mon, 08 Oct 2018 14:38:14 +0000
Message-ID: <48025.rc223387679@nixpkgs.nixlore.dev>
In-Reply-To: <48025.patch.467bec34bb24@nixpkgs.nixlore.dev>
References: <48025@nixpkgs.nixlore.dev> <48025.patch.467bec34bb24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48025#discussion_r223387679
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -115,10 +115,17 @@
> [...]
> +<screen language="commands"># parted /dev/sda -- mkpart primary 512MiB -8GiB</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Next, add a <emphasis>swap</emphasis> partition. The size required will
> +       vary according to needs, here a 8GiB one is created.
> +<screen language="commands"># parted /dev/sda -- mkpart primary linux-swap -8GiB -1MiB</screen>

Instead of -1 we could use 100%
