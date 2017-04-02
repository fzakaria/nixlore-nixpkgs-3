From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Sun, 02 Apr 2017 22:25:47 +0000
Message-ID: <18443.c291019624@nixpkgs.nixlore.dev>
In-Reply-To: <18443@nixpkgs.nixlore.dev>
References: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443#issuecomment-291019624
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Should an RFC be opened for this? I also think that this would be a good idea but I'm not sure if it would be worth the extra effort. But if we can fix all/most of the issues I don't think we would need an RFC.

> Swap Encryption is really the sensible default given the amount of sensitive information that RAM can contain.

Do we have any sources on this? I don't really think that this is wrong but IIRC programs like OpenSSH, GnuPG, ... should prevent sensitive information (like keys or passwords) from getting swapped so that it actually shouldn't be that bad (but I might be very wrong about this...).

**Edit**: Some sources:
https://linux.die.net/man/2/mlock
> mlock() and mlockall() respectively lock part or all of the calling process's virtual address space into RAM, preventing that memory from being paged to the swap area.

https://www.gnupg.org/faq/gnupg-faq.html
> GnuPG tries to lock memory so that no other process can see it and so that the memory will not be written to swap.

But of course this doesn't mean that all applications that should use this are actually using it...

Also I'd say that this only makes sense with at least an encrypted home partition and on a fully encrypted system (e.g. via LVM) the swap should already be encrypted and we would loose performance by encrypting it twice (imho we should at least put a note inside the manual that the swap shouldn't be on an already encrypted LVM-VG/PV).

> :-1: on this, because first of all this breaks hibernation

IMHO we should solve that as well, at least by placing a comment in the config file (and in the install part manual).

> I'd only make it default if we have sufficient NixOS VM test(s) for that.

:+1: - I already experienced two problems with encryption (due to advanced use-cases tho). It might easily break some setups in unexpected ways.

Another possible problem could be the performance on old/low-end systems or systems with very fast SSDs (on my system the latter shouldn't be a problem (theoretically) but it could be on other systems).

**Edit**: I also don't know if we should allow discards/TRIM or not (and if TRIM makes sense for a swap). AFAIK it shouldn't have a huge security impact and therefore it usually shouldn't be a problem. I guess the best source for this is a blog post from the [main cryptsetup developer](https://gitlab.com/cryptsetup/cryptsetup/graphs/master) Milan Broz: [TRIM & dm-crypt ... problems?](https://asalor.blogspot.de/2011/08/trim-dm-crypt-problems.html)

**Edit** (forgot to mention...): Overall I really like this idea but I think we should further discuss the actual implementation. E.g., if possible, it might be a good idea to offer an option for `nixos-generate-config` to disable encryption. And imho we should better document encryption inside the nixos manual (can be done after this PR).
