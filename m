From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Wed, 01 Nov 2017 03:50:53 +0000
Message-ID: <31068.rc148177642@nixpkgs.nixlore.dev>
In-Reply-To: <31068.rc148176471@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.rc148176471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r148177642
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -67,7 +100,25 @@
> [...]
> +      <varlistentry><term>UEFI systems</term>
> +      <listitem><para>For creating boot partitions:
> +    <command>mkfs.fat</command>.  Again it’s recommended to assign a
> +    label to the boot partition: <option>-L
> +    <replaceable>label</replaceable></option>. For example:
> +
> +<screen>
> +# mkfs.fat -F 32 -L boot /dev/sda3</screen>

The plan behind numbering the partitions the way that I have partly to match the partition numbers in the rest of the installation documentation (sda1 for / and sda2 for /swap), and partly to simplify the merging of the BIOS and UEFI documentation.

I can try something different there, but it could be a bit dicey.
