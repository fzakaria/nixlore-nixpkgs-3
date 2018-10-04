From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 02:10:39 +0000
Message-ID: <47697.rc222519919@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222512289@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222512289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222519919
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +<screen language="commands"># parted /dev/sda -- mklabel msdos</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Add a <emphasis>swap</emphasis> partition. The size required will vary
> +       according to needs, here a 8GiB one is created.
> +<screen language="commands"># parted /dev/sda -- mkpart primary linux-swap 1M 8GiB</screen>

Yes, this since their white-space matters, they are cattywampus across the manual. Though the initial tag could be left indented, `make format` changes that.
