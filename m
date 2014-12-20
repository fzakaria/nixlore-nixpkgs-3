From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Sat, 20 Dec 2014 08:01:51 +0000
Message-ID: <5392.c67728608@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67728608
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that calling the attribute `gcc` is confusing if we accept clang inside it, especially since until recently nothing but gcc was usable in the place. I would prefer to use generic `cc` strings and let the range of supported compilers+versions on each part/package of nixpkgs separately (it could be extended in future).

What we assume from the compiler... somehow comes implicitly from what compilers we actually use actively. IMHO many packages will have problems even with clang, just because upstream didn't think of the option, and other compilers will be mostly unusable (without patching).
