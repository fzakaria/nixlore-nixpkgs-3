From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: hardcode HEXDATE
Date: Thu, 19 Mar 2020 18:55:44 +0000
Message-ID: <82839.rc395250727@nixpkgs.nixlore.dev>
In-Reply-To: <82839.rc395222179@nixpkgs.nixlore.dev>
References: <82839@nixpkgs.nixlore.dev> <82839.rc395222179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839#discussion_r395250727
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation {
>      "DATADIR=$(out)/share"
>      "MANDIR=$(out)/share/man"
>      "PERL=perl"
> +    "HEXDATE=0x00000000" # hardcode HEXDATE to improve reproducibility

Actually, I don't think that's an issue. Integrity checking tries to detect whether the memdisk image was written completely, and the value is intended to be random. This looks like it:

```
ldlinux_magic	dd LDLINUX_MAGIC
		dd LDLINUX_MAGIC^HEXDATE
```

However, I don't think this should cause practical issues as syslinux is specifically to be used for our ISO images - the chance the process will stop in middle of inserting syslinux is very very very very small. As such, I think 0x00000000 is fine. LDLINUX_MAGIC is a sufficiently random-looking value.
