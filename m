From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 4.14.8 -> 4.14.9
Date: Mon, 25 Dec 2017 20:12:41 +0000
Message-ID: <33049.c353888933@nixpkgs.nixlore.dev>
In-Reply-To: <33049@nixpkgs.nixlore.dev>
References: <33049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33049#issuecomment-353888933
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to changes in the way stacktraces are produced on x86_64.

From the changelog on stable@vger.kernel.org:

```

Josh Poimboeuf (12):
      objtool: Don't report end of section error after an empty unwind hint
      x86/head: Remove confusing comment
      x86/head: Remove unused 'bad_address' code
      x86/head: Fix head ELF function annotations
      x86/boot: Annotate verify_cpu() as a callable function
      x86/xen: Fix xen head ELF annotations
      x86/xen: Add unwind hint annotations
      x86/head: Add unwind hint annotations
      x86/unwind: Rename unwinder config options to 'CONFIG_UNWINDER_*'
      x86/unwind: Make CONFIG_UNWINDER_ORC=y the default in kconfig for 64-bit
      x86/asm: Don't use the confusing '.ifeq' directive
      x86/unwinder: Handle stack overflows more gracefully

```


Those changes seem to be backports from the 4.15 development. I can
dig deeper if you need more details.
