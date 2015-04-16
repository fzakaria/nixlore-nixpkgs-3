From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Thu, 16 Apr 2015 06:15:46 +0000
Message-ID: <7406.c93653092@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-93653092
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual os-prober-based grub generator comes from grub itself. In fact, the current NixOS package includes it:

```
tmtynkky@nixvm:~]$ find /nix/store/ -iname 30_os-prober
/nix/store/b9d48fbq9g9nfk7cz0bddlff1icbh9al-grub-2.02-git-2ae9457/etc/grub.d/30_os-prober
```

I suppose getting the grub scripts to work on NixOS would be a logical first step. FWIW on Arch it looks like it can be simply executed:

```
0 thinkpad ~ » sudo /etc/grub.d/30_os-prober 2>/dev/null                                                                                                                                                                 09:13:42
menuentry 'Windows Vista (loader) (on /dev/sda1)' --class windows --class os $menuentry_id_option 'osprober-chain-16CA2533CA251093' {
    insmod part_msdos 
    insmod ntfs
    set root='hd0,msdos1'
    if [ x$feature_platform_search_hint = xy ]; then
      search --no-floppy --fs-uuid --set=root --hint-bios=hd0,msdos1 --hint-efi=hd0,msdos1 --hint-baremetal=ahci0,msdos1  16CA2533CA251093
    else
      search --no-floppy --fs-uuid --set=root 16CA2533CA251093
    fi
    chainloader +1
}
```
