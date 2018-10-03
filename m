From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 16:02:46 +0000
Message-ID: <47697.rc222369792@nixpkgs.nixlore.dev>
In-Reply-To: <47697.rc222364917@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev> <47697.rc222364917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#discussion_r222369792
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -4,119 +4,213 @@
> [...]
> +       </note>
> +      </para>
> +     </listitem>
> +     <listitem>
> +      <para>
> +       Next, add the <emphasis>root</emphasis> partition. This will fill the
> +       remainder ending part of the disk.
> +<screen language="commands"># parted /dev/sda -- mkpart primary 8.5GiB -1MiB</screen>

Parted takes `type [part-type] start  end` params, -1 is the end, not -0, confusingly enough. Furthermore, with `-1s` it seems to error out with the backup GPT table, compared to `-1s` on MBR. The steps here are the same as used in the installer test, with tweaked values.
