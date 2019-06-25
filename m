From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Tue, 25 Jun 2019 07:14:53 +0000
Message-ID: <63708.c505318529@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-505318529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the discussion should be more about the individual changes, probably in separate threads/tickets.  Generally though, if some patches/settings are so good, why don't they get integrated/defaulted upstream?

#### GCC:

- IIRC system-wide `-O3` is not recommended, as it generally allows expensive trade-offs that you probably only want to take on performance-critical parts (and still maybe not all of them)
- `arch`, `tune`: these are about improving performance on some CPUs at the expense of making others slower or not working at all &ndash; that doesn't seem suitable for general-purpose distribution/binaries (general-purpose in terms of CPU choice).  Adding yet another "platform" (in terms of rebuilding and distributing) would be quite expensive, so the best I expect is for interested people to build everything themselves, but then they might prefer even closer tailoring, e.g. `-march=native`.
- LTO: opensuse now [enables this system-wide](https://hubicka.blogspot.com/2019/05/gcc-9-link-time-and-inter-procedural.html) and only disables it on particular packages, so that sounds OK, but we should first upgrade the default compiler to 8 or 9
