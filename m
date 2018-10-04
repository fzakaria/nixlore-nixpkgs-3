From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Thu, 04 Oct 2018 01:33:58 +0000
Message-ID: <47697.rc222515966@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222512388@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222512388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222515966
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +       Create a <emphasis>GPT</emphasis> partition table.
> +<screen language="commands"># parted /dev/sda -- mklabel gpt</screen>
>        </para>
>       </listitem>
> +     <listitem>
> +      <para>
> +       Add a <emphasis>swap</emphasis> partition. The size required will vary
> +       according to needs, here a 8GiB one is created. The space left in front

A simple way to expand this further would be to drop the second sentence and say something like "You will need at least as much swap space as RAM if you want to hibernate."
