From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 04 Apr 2019 03:24:10 +0000
Message-ID: <43795.c479735396@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-479735396
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fosskers I am not sure about the drawbacks yet. My `man gcc` says:

> Use these options on systems where the linker can perform optimizations to improve locality of reference in the instruction space.  Most systems using the ELF object format and SPARC processors running Solaris 2 have linkers with such optimizations.  AIX may have these optimizations in the future.
>
> Only use these options when there are significant benefits from doing so.  When you specify these options, the assembler and linker create larger object and executable files and are also slower.  You cannot use gprof on all systems if you specify this option, and you may have problems with debugging if you specify both this option and -g.

I am not sure what the reason for _"executable files [...] are also slower"_ .

https://stackoverflow.com/questions/4274804/query-on-ffunction-section-fdata-sections-options-of-gcc sheds some insight but I've also asked for details regarding static exes there.

Also I've only tried `-ffunction-sections`, not `-fdata-sections`.
