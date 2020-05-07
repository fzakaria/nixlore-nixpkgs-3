From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Thu, 07 May 2020 10:27:45 +0000
Message-ID: <55276.c625169324@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-625169324
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assessment that putting nss modules in a global path leads to issues seems to be debunked.

`dlsym/dlopen`'ing nss modules from different versions of Glibc should just work; and is ABI-stable according to the glibc developers:

https://sourceware.org/legacy-ml/libc-help/2016-12/msg00006.html

Note that the question was even asked in relation to a NixOS issue :) 

The original question:

> Nikolay (CC) and I are trying[1] to properly integrate third-party NSS modules
into NixOS[2]. We'd like to share existing modules compiled against different versions of glibc. Is it a safe thing to do? What are the chances of modules breaking that way for updated versions of glibc?


The answer:
> TLDR; You can mix any NSS modules you want with any version of glibc. The dlopen and dlsym interface used isolates you from ABI issues. The API issues that result could be problematic though, and some features could return errors if the underlying NSS service module DSOs don't implement the required low-level functions required by the high-level APIs.
