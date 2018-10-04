From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:54:36 +0000
Message-ID: <47697.rc222518187@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222514697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222514697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222518187
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +<screen language="commands"># parted /dev/sda -- mkpart primary 8.5GiB -1MiB</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Finally, the <emphasis>boot</emphasis> partition. NixOS by default uses
> +       the ESP (EFI system partition) as its <emphasis>/boot</emphasis>
> +       partition. It uses the intiially reserverd 512MiB at the start of the

It's created last so it gets `/dev/sda3` so the instructions match up later, `sda1` as swap and `sda2` as the root filesystem for both partitioning scheme. Otherwise, we need to go all meta and never refer to the partitions again (and rewrite what I didn't want to touch).
