From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax-utils: Out of bounds read fix
Date: Wed, 22 Mar 2017 11:35:35 +0000
Message-ID: <24186.c288372492@nixpkgs.nixlore.dev>
In-Reply-To: <24186@nixpkgs.nixlore.dev>
References: <24186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24186#issuecomment-288372492
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice problem solving with the diff!

Generally diffing between our current version and the upstream's master version will include way too much, and is equivalent to just switching to their unstable / git version. This isn't usually what we want to do.

Reading the report, I saw:
```
Commit fix
https://github.com/gentoo/pax-utils/commit/e577c5b7e230c52e5fc4fa40e4e9014c634b3c1d
https://github.com/gentoo/pax-utils/commit/858939ea6ad63f1acb4ec74bba705c197a67d559
```
We usually prefer to use patches directly from upstream, and if a report includes a fix, even better.

These commits can be accessed as patches directly, at:

 - https://github.com/gentoo/pax-utils/commit/e577c5b7e230c52e5fc4fa40e4e9014c634b3c1d.patch
 - https://github.com/gentoo/pax-utils/commit/858939ea6ad63f1acb4ec74bba705c197a67d559.patch

Here we can use `fetchpatch`:
```nix
  patches = [
    (fetchpatch {
      name = "scanelf-check-range-of-hash-bucket.patch";
      url = "https://github.com/gentoo/pax-utils/commit/e577c5b7e230c52e5fc4fa40e4e9014c634b3c1d.patch";
      sha256 = "";
    })
    (fetchpatch {
      name = "checking-memory-elf-ranges.patch";
      url = "https://github.com/gentoo/pax-utils/commit/858939ea6ad63f1acb4ec74bba705c197a67d559.patch";
      sha256 = "";
    })
  ];
```
I'm now reminded that you tried this already, and ran in to the patches not applying cleanly.

Running `nix-build . -A pax-utils --keep-failed` outputs:
```
applying patch /nix/store/zpg4awvj8ngka1376i88xm9llhf2qv55-checking-memory-elf-ranges.patch
patching file dumpelf.c
Hunk #1 succeeded at 376 (offset -9 lines).
patching file paxelf.h
Hunk #1 FAILED at 39.
1 out of 1 hunk FAILED -- saving rejects to file paxelf.h.rej
patching file scanelf.c
Hunk #4 succeeded at 336 (offset -1 lines).
Hunk #5 succeeded at 482 (offset -1 lines).
Hunk #6 succeeded at 1500 (offset -1 lines).
note: keeping build directory ‘/tmp/nix-build-pax-utils-1.2.2.drv-1’
```
Looking at the rejected patch at `/tmp/nix-build-pax-utils-1.2.2.drv-0/pax-utils-1.2.2/paxelf.h.rej`, and the original version at `/tmp/nix-build-pax-utils-1.2.2.drv-0/pax-utils-1.2.2/paxelf.h.orig`, it looks like the patch fails because our version has no `VALID_PHDR` to be patched:
```patch
--- paxelf.h
+++ paxelf.h
@@ -39,17 +39,15 @@
 #define SYM32(ptr) ((Elf32_Sym *)(ptr))
 #define SYM64(ptr) ((Elf64_Sym *)(ptr))
 
+#define VALID_RANGE(elf, offset, size) \
+	((uint64_t)(size) <= (uint64_t)elf->len && \
+	 (uint64_t)(offset) <= (uint64_t)elf->len - (uint64_t)(size))
 #define VALID_SHDR(elf, shdr) \
 	(shdr && \
 	 EGET(shdr->sh_type) != SHT_NOBITS && \
-	 EGET(shdr->sh_offset) < (uint64_t)elf->len && \
-	 EGET(shdr->sh_size) < (uint64_t)elf->len && \
-	 EGET(shdr->sh_offset) <= elf->len - EGET(shdr->sh_size))
+	 VALID_RANGE(elf, EGET(shdr->sh_offset), EGET(shdr->sh_size)))
 #define VALID_PHDR(elf, phdr) \
-	(phdr && \
-	 EGET(phdr->p_filesz) < (uint64_t)elf->len && \
-	 EGET(phdr->p_offset) < (uint64_t)elf->len && \
-	 EGET(phdr->p_filesz) <= elf->len - EGET(phdr->p_offset))
+	(phdr && VALID_RANGE(elf, EGET(phdr->p_offset), EGET(phdr->p_filesz)))
 
 /* prototypes */
 extern char *pax_short_hf_flags(unsigned long flags);
```
vs:
```h
#define SYM32(ptr) ((Elf32_Sym *)(ptr))
#define SYM64(ptr) ((Elf64_Sym *)(ptr))

#define VALID_SHDR(elf, shdr) \
        (shdr && \
         EGET(shdr->sh_type) != SHT_NOBITS && \
         EGET(shdr->sh_offset) < (uint64_t)elf->len && \
         EGET(shdr->sh_size) < (uint64_t)elf->len && \
         EGET(shdr->sh_offset) <= elf->len - EGET(shdr->sh_size))

/* prototypes */
extern char *pax_short_hf_flags(unsigned long flags);
```
At this point, we could _fix_ the patch to work for us, but given:

(1) there is no CVE
(2) debian's security tracker marks this as "Unimportant": https://security-tracker.debian.org/tracker/TEMP-0856196-13C562

I think it is best to wait for a new release.
