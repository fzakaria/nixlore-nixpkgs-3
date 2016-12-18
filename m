From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Sun, 18 Dec 2016 22:43:26 +0000
Message-ID: <21273.rc92952998@nixpkgs.nixlore.dev>
In-Reply-To: <21273.rc92952895@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev> <21273.rc92952895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#discussion_r92952998
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
> @@ -39,7 +39,7 @@ mkdir -p $out
>  for PREP in $prepend; do
>    cat $PREP >> $out/initrd
>  done
> -(cd root && find * -print0 | cpio -o -H newc -R 0:0 --null | perl $cpioClean | $compressor >> $out/initrd)
> +(cd root && find * -print0 | sort -z | cpio -o -H newc -R 0.0 --null | perl $cpioClean | $compressor > $out/initrd)

Thanks. I failed to notice those minute differences while squashing; I'll ensure that the squashed version is in line with the modern code.
