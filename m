From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:23:46 +0000
Message-ID: <47697.rc222514789@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222514697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222514697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222514789
X-GitHub-Login: grahamc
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

Why do we create the boot partition last, instead of first? Making it last causes the first step to be a bit awkward -- having to explain the gap.
