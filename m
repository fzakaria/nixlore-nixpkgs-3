From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Tue, 07 Nov 2017 01:31:29 +0000
Message-ID: <31068.rc149252671@nixpkgs.nixlore.dev>
In-Reply-To: <31068.rc148176471@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev> <31068.rc148176471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#discussion_r149252671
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

I did a small amount of digging, and I don't think the EFI boot loader needs to be on any particular partition.  For some reason I'm seeing sda3 popping up a few times when I google for information on this, although it's only sda3 in my proposed change to limit the scope of the change and try to merge the BIOS and UEFI instructions without it all turning into a mess.
