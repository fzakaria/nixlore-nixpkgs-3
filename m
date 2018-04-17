From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clarify installation steps w.r.t. disk partitions
Date: Tue, 17 Apr 2018 12:46:54 +0000
Message-ID: <39066.rc182058690@nixpkgs.nixlore.dev>
In-Reply-To: <39066.rc182057630@nixpkgs.nixlore.dev>
References: <39066@nixpkgs.nixlore.dev> <39066.rc182057630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39066#discussion_r182058690
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -115,23 +115,17 @@ for a UEFI installation is by and large the same as a BIOS installation. The dif
> [...]
>      <command>mkfs.fat</command>.  Again it’s recommended to assign a
> -    label to the boot partition: <option>-L
> +    label to the boot partition: <option>-n
>      <replaceable>label</replaceable></option>. For example:
> 
>  <screen>
> -# mkfs.fat -F 32 -L boot /dev/sda3</screen>
> +# mkfs.fat -F 32 -n boot /dev/sda3</screen>

Lower-case FAT partition labels are a problem for windows, but not for Linux. We could make sure and use `BOOT` everywhere. It is not necessary technically, but won't lead to a warning which might distract novice users.
