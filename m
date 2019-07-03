From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 03 Jul 2019 15:24:47 +0000
Message-ID: <63708.c508140845@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-508140845
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak It is definitely an interesting project that, on average, tends to be roughly 10% faster overall (compared to standard -O2 compilation). In select workloads, an optimized setup will yield a nearly 200% faster package on modern CPUs compared to -O2. Of course, compiling from source takes some time, though an entire world rebuild on my laptop (Dell Latitude 5300) easily finishes overnight.

Stats can be seen (with a grain of salt since dependent libraries aren't compiled with these flags) here: https://www.phoronix.com/scan.php?page=article&item=gcc9-skylake-avx512

Some packages work OOTB with aggressive optimizations, others need workarounds (see GentooLTO's work here: https://github.com/InBetweenNames/gentooLTO/blob/master/sys-config/ltoize/files/package.cflags/ltoworkarounds.conf). All in all, I'd love to see NixOS support more aggressive optimizations (with workarounds added as-needed) for those who are willing to take the time and risk of using them. Obviously it would have to be an exclusively opt-in feature since it would most likely violate purity and could break after any given update. Though the atomic feature of NixOS is what makes me want to switch to it from Gentoo. If a package update breaks on Gentoo, you  have a non-functional system until you identify what compiler flag caused an issue. Even worse, a build can succeed but the package can be broken, which takes a lot of troubleshooting (was it a dependent library, an optional dependency, etc?). On NixOS, I can rollback and test different combinations until everything works. Absolutely ingenious system that any source-based distro should adopt.
