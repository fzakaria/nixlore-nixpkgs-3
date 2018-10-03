From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 16:04:34 +0000
Message-ID: <47697.rc222370422@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222364114@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222364114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222370422
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +       Create a <emphasis>MBR</emphasis> partition table.
> +<screen language="commands"># parted /dev/sda -- mklabel msdos</screen>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Add a <emphasis>swap</emphasis> partition. The size required will vary
> +       according to needs, here a 8GiB one is created.

Good comments: I added text around the existing defaults to 8GiB and this is something I had noted in my *actual* refactor of the installation instructions; right now those instructions are the *same setup as previously done*, except it's `parted` instead of `fdisk`, and adds a bit more context around the instructions.

So the fact that these are the previous instructions is the reason it's using this 8GiB swap partition without questioning its use, and without checking into using a swap file instead.
