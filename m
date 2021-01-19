From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider lld as linker on ELF (Linux)
Date: Tue, 19 Jan 2021 18:06:18 +0000
Message-ID: <27951.c763021763@nixpkgs.nixlore.dev>
In-Reply-To: <27951@nixpkgs.nixlore.dev>
References: <27951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27951#issuecomment-763021763
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2020 [a new Mach-O backend was added](https://reviews.llvm.org/D75382). According to the homepage, "[t]he linker supports ELF (Unix), PE/COFF (Windows), Mach-O (macOS) and WebAssembly in descending order of completeness." While I cannot personally attest to it, I have heard good reports of people being able to use LLD for Mach-O. That being said the new hurdle is with Apple moving to AArch64 and requiring that executable binaries be code signed on the new macOS machines. (Which the system linker (ld64) does by default.)
