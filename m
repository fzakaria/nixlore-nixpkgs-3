From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 12:16:28 +0000
Message-ID: <21606.c270358204@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270358204
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's because libcrypto loaded in the address space of Java takes priority over symbols in Conscrypt. I thought this was impossible; my theory is that GOT is filled from the same global namespace even for statically linked symbols when they are compiled as PIC. Strange! 
-- 
Nikolay.
